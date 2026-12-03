#!/usr/bin/env bash
# Bootstrap missing generations/checks at tau=0.6, then reuse them for no-conf.
set -euo pipefail
if [[ ! -f checker.py && -f /app/checker.py ]]; then
  shopt -s dotglob nullglob
  for item in /app/*; do
    [[ "$(basename "$item")" == run_chtc.sh ]] || cp -a "$item" .
  done
fi
[[ -f checker.py ]] || { echo 'Run from the project directory.' >&2; exit 2; }
export CUDA_VISIBLE_DEVICES=0,1
export VLLM_WORKER_MULTIPROC_METHOD=spawn
export USER="${USER:-chtc-$(id -u)}"
export LOGNAME="${LOGNAME:-$USER}"
export RAY_TMPDIR=/tmp
exec "${PIPELINE_PYTHON:-python3}" - "$@" <<'PY'
import argparse
import json
import os
from pathlib import Path
import re
import selectors
import shutil
import signal
import subprocess
import sys
import tempfile
import time

def terminate(signum, frame):
    raise SystemExit(128 + signum)

signal.signal(signal.SIGTERM, terminate)

sys.path.insert(0, str(Path.cwd()))
from llm import modelpaths, is_api_model, is_claude_code_model, validate_devstral_dependencies

parser = argparse.ArgumentParser(description=(
    'Reuse saved checks/generations, run conformance+active at 0.6 and '
    'logprob+active without conformance. '
    'Missing checks trigger generation and a full threshold=0.6 run first; Muse uses Together API.'))
parser.add_argument('--model', '--model-path', required=True,
                    help='Local model directory/mkey, or muse30 for Together API')
parser.add_argument('--mkey', help='Registered mkey, needed for a custom directory name')
parser.add_argument('--datasets', nargs='+',
                    default=['c2s_sub', 'buggycodes', 'buggyasrts', 'naturalness'])
parser.add_argument('--source-root', default='results', help='Root of existing dataset/checks reports')
parser.add_argument('--output-root', default='results', help='Root for dataset/checks/setting outputs')
parser.add_argument('--max-tokens', type=int, default=8192, help='Generation/conformance output budget for fresh runs')
parser.add_argument('--nsamples', type=int, help='Candidates per task (default 5; buggyasrts 3)')
parser.add_argument('--limit', type=int, default=0, help='First N problems per setting (0=all)')
parser.add_argument('--prepare-only', action='store_true', help='Prepare source reports and inputs, no checker/GPU')
parser.add_argument('--force', action='store_true', help='Overwrite output instead of resuming')
parser.add_argument('--keep-work', action='store_true', help='Keep independent active comparison/replay files')
parser.add_argument('--shutdown-grace', type=float, default=30,
                    help='Seconds allowed for exit AFTER final report is written (not a task timeout)')
parser.add_argument('--tp', type=int, default=2, help='GPU count for missing-logprob scoring')
parser.add_argument('--context-length', type=int, help='Optional scoring context; too-long inputs fail, never truncate')
parser.add_argument('--gpu-memory-utilization', type=float, default=0.85)
args = parser.parse_args()
if args.max_tokens < 1 or (args.nsamples is not None and args.nsamples < 1) or args.limit < 0 or args.shutdown_grace < 0 or args.tp < 1:
    parser.error('limit/grace must be nonnegative and tp must be positive')
if not 0 < args.gpu_memory_utilization < 1 or (args.context_length is not None and args.context_length < 2):
    parser.error('Invalid GPU memory utilization or context length')

def normalize(value):
    return re.sub(r'[^a-z0-9]', '', value.lower())

requested_name = Path(args.model.rstrip('/')).name
mkey = args.mkey or (args.model if args.model in modelpaths else next(
    (key for key, path in modelpaths.items()
     if normalize(Path(path).name) == normalize(requested_name)), None))
if mkey not in modelpaths or (is_api_model(mkey) and mkey != "muse30") or is_claude_code_model(mkey):
    parser.error('Choose mkey: gpt-oss, gpt-oss-20, qw32, ds-r1-32, devstral24, or muse30 (Together API)')
model_path = Path(modelpaths[mkey] if is_api_model(mkey) or args.model in modelpaths else args.model)
if not args.prepare_only and not is_api_model(mkey) and not model_path.is_dir():
    parser.error(f'Local model directory does not exist: {model_path}')
if mkey == "devstral24" and not args.prepare_only:
    try:
        validate_devstral_dependencies()
    except RuntimeError as exc:
        parser.error(str(exc))
report_model = Path(modelpaths[mkey]).name.replace('.', '')
groups = []
for name in args.datasets:
    group = {'c2s_sub': 'c2s_aug_sub'}.get(name, name)
    if group not in {'c2s_aug_sub', 'buggycodes', 'buggyasrts', 'naturalness'}:
        parser.error(f'Unsupported dataset: {name}')
    if group not in groups:
        groups.append(group)

header = re.compile(r'^########## (.*?) ##########\s*$', re.M)
jobs = []
def load_blocks(group, source):
    text = source.read_text()
    matches = list(header.finditer(text))
    if not matches:
        parser.error(f'No tasks in {source}')
    blocks = []
    for index, match in enumerate(matches[:args.limit or None]):
        end = text.find('####################', match.end())
        if end < 0:
            parser.error(f'Incomplete source entry: {match.group(1)}')
        task = match.group(1)
        if not task.endswith('.check'):
            parser.error(f'Invalid source entry: {task}')
        generation = Path(task[:-6])
        # Older C2S Sub reports retain the pre-rename combinedcodes_sub path.
        # Relocate only the copied header, never the original report/candidates.
        if group == 'c2s_aug_sub' and not Path(str(generation) + '.extract').is_file():
            relocated = Path(str(generation).replace('/combinedcodes_sub/', '/c2s_aug_sub/', 1))
            if Path(str(relocated) + '.extract').is_file():
                generation = relocated
                task = str(generation) + '.check'
        if not Path(str(generation) + '.extract').is_file():
            parser.error(f'Missing saved assertion file: {generation}.extract')
        block = text[match.start():end + 20] + '\n'
        block = block.replace(match.group(0), f'########## {task} ##########', 1)
        blocks.append((task, block))
    return blocks

def prepare(group, blocks, output):
    inputs = output / 'inputs'
    inputs.mkdir(parents=True, exist_ok=True)
    source_copy = output / f'source_checks-{mkey}.txt'
    source_copy.write_text(''.join(block for _, block in blocks))
    with tempfile.TemporaryDirectory(prefix='active-dispatch-') as temporary:
        dispatched = {}
        for task, _ in blocks:
            name = Path(task[:-6]).name
            target = inputs / name
            if target.exists():
                continue
            match = re.fullmatch(r'(.*?)([0-9]+)onedown\.java\.([0-9]+)', name)
            if match is None:
                raise ValueError(f'Cannot resolve Java input name: {name}')
            prefix, local_index, _ = match.groups()
            if '.' in prefix:
                java = Path('datasets').joinpath(*prefix.split('.')).with_suffix('.java')
            else:
                java = Path('datasets') / group / f'{prefix}.java'
            if not java.is_file():
                raise FileNotFoundError(java)
            if java not in dispatched:
                folder = Path(temporary) / str(len(dispatched))
                subprocess.run([sys.executable, 'utils/dispatch.py', '--infile', str(java),
                                '--outdir', str(folder), '--write', '--obsonly'], check=True)
                dispatched[java] = folder
            local_stem = f'{java.stem}{local_index}onedown.java'
            candidates = [p for p in dispatched[java].iterdir()
                          if p.name.rsplit('.', 1)[0] == local_stem
                          or p.name.rsplit('.', 1)[0].endswith('.' + local_stem)]
            if len(candidates) != 1:
                raise ValueError(f'Cannot uniquely align {name}: {candidates}')
            shutil.copyfile(candidates[0], target)
    return inputs, source_copy

def stop_group(process):
    # No global pkill/ray stop: only descendants in this job's private session.
    for sig in (signal.SIGTERM, signal.SIGKILL):
        try:
            os.killpg(process.pid, sig)
        except ProcessLookupError:
            break
        if sig == signal.SIGTERM:
            time.sleep(1)
    process.wait()

def run_checker(command, env, log_path, report, marker=b'Active rerun report: '):
    complete = False
    deadline = None
    exited_at = None
    pending = b''
    with log_path.open('ab', buffering=0) as log:
        log.write(('\nCOMMAND: ' + json.dumps(command) + '\n').encode())
        process = subprocess.Popen(command, env=env, stdin=subprocess.DEVNULL,
                                   stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                   start_new_session=True)
        selector = selectors.DefaultSelector()
        selector.register(process.stdout, selectors.EVENT_READ)
        try:
            while True:
                for key, _ in selector.select(timeout=0.2):
                    chunk = os.read(key.fileobj.fileno(), 65536)
                    if not chunk:
                        selector.unregister(key.fileobj)
                        continue
                    log.write(chunk)
                    sys.stdout.buffer.write(chunk)
                    sys.stdout.buffer.flush()
                    pending += chunk
                    while b'\n' in pending:
                        line, pending = pending.split(b'\n', 1)
                        if line.startswith(marker):
                            complete = True
                            deadline = time.monotonic() + args.shutdown_grace
                code = process.poll()
                if code is not None:
                    # A failed worker may keep stdout open after checker exits.
                    # Drain remaining output briefly, then clean the session.
                    if exited_at is None:
                        exited_at = time.monotonic()
                    if not selector.get_map() or complete or time.monotonic() - exited_at >= 1:
                        break
                if complete and time.monotonic() >= deadline:
                    notice = ('Report saved; checker exit is stalled. '
                              'Cleaning this experiment process group and continuing.\n')
                    print(notice, end='', flush=True)
                    log.write(notice.encode())
                    code = 0
                    break
        finally:
            stop_group(process)
            selector.close()
            process.stdout.close()
    if code != 0 or not complete or not report.exists():
        raise RuntimeError(f'Checker failed (exit={code}, report_saved={complete}); see {log_path}')
    errors = report.read_text().count('\nactive_error:') if report.is_file() else 0
    if errors:
        raise RuntimeError(f'{errors} entries have active_error in {report}; inspect before using metrics')


def local_environment():
    env = dict(os.environ)
    sizing = {'tensor_parallel_size': args.tp,
              'gpu_memory_utilization': args.gpu_memory_utilization,
              'distributed_executor_backend': 'mp'}
    if args.context_length is not None:
        sizing['max_model_len'] = args.context_length
    env.update(LOCAL_LLM_MKEY=mkey, LOCAL_LLM_MODEL_PATH=str(model_path),
               LOCAL_LLM_VLLM_KWARGS=json.dumps(sizing),
               LOCAL_LLM_MAX_TOKENS=str(args.max_tokens),
               PROBCHECKER_MODEL_PATH=str(model_path), PROBCHECKER_MKEY=mkey,
               PROBCHECKER_VLLM_KWARGS=json.dumps(sizing), CHECKER_COMPLETION_MARKER='1')
    return env

def bootstrap(group):
    output = Path(args.output_root) / group / 'checks' / 'active_conformance_threshold_0p6'
    inputs = output / 'inputs'
    inputs.mkdir(parents=True, exist_ok=True)
    # Split each source in isolation, then select only onedown problem files.
    # Dispatched prefixes preserve mutant/dataset identity, preventing collisions.
    for java in sorted((Path('datasets') / group).rglob('*.java')):
        if not '@@@' in java.read_text():
            continue
        with tempfile.TemporaryDirectory(prefix='ag-') as temporary:
            subprocess.run([sys.executable, 'utils/dispatch.py', '--infile', str(java),
                            '--outdir', temporary, '--write', '--obsonly'], check=True)
            for item in Path(temporary).glob('*onedown.java.*'):
                target = inputs / item.name
                if not target.exists():
                    shutil.copyfile(item, target)
    names = sorted(item.name for item in inputs.iterdir() if re.search(r'onedown\.java\.[0-9]+$', item.name))
    names = names[:args.limit or None]
    if not names:
        raise RuntimeError(f'No assertion inputs found for {group}')
    # Use a private selected-input directory; --limit must not leak to full runs.
    selected = Path(tempfile.mkdtemp(prefix='ai-'))
    for name in names:
        shutil.copyfile(inputs / name, selected / name)
    samples = args.nsamples or (3 if group == 'buggyasrts' else 5)
    generation_root = Path(args.output_root) / group
    generation = generation_root / Path(modelpaths[mkey]).name / 'default-0.6-True'
    report = output / f'results{group}{report_model}default-06-True.txt'
    env = local_environment()
    work = Path(tempfile.mkdtemp(prefix='ac-'))
    env.update(CHECKER_TMP_DIR=str(work), RAY_TMPDIR=str(work))
    try:
        if args.prepare_only:
            print(f'Fresh run prepared: {group}, {len(names)} tasks, {samples} candidates/task', flush=True)
            return None
        command = [sys.executable, '-u', 'main.py', '--codedir', str(selected),
                   '--modellist', mkey, '--resultdir', str(generation_root),
                   '--temp', '0.6', '--nsamples', str(samples), '--max-tokens', str(args.max_tokens),
                   '--logprob', '--write', '--resume', '--completion-marker']
        complete_generation = all(
            (generation / name).is_file()
            and (generation / (name + '.extract')).is_file()
            and (generation / (name + '.logprob')).is_file()
            and (generation / (name + '.extract')).read_text().count('-' * 20) == samples
            for name in names)
        if not complete_generation:
            run_checker(command, env, output / f'generation-{mkey}.log', generation,
                        marker=b'Generation complete: ')
        else:
            print(f'Reusing complete saved generation: {generation}', flush=True)
        kwargs = {'rdtp_check': {'mkey_backward': mkey, 'mkey_nli': mkey, 'threshold': 0.6}}
        command = [sys.executable, '-u', 'checker.py', '--datasets', 'datasets',
                   '--combinedcodesdir', f'datasets/{group}', '--codedir', str(selected),
                   '--resultlist', str(generation), '--checkerkwargs', json.dumps(kwargs),
                   '--active-score', 'conformance', '--selection-mode', 'active',
                   '--outdir', str(output), '--outname', report.name, '--write']
        if not args.force:
            command += ['--resume']
        run_checker(command, env, output / f'experiment-{mkey}.log', report,
                    marker=b'Checker report complete: ')
        if len(header.findall(report.read_text())) != len(names):
            raise RuntimeError(f'Incomplete full-check report: {report}')
        return report
    finally:
        shutil.rmtree(selected, ignore_errors=True)
        if args.keep_work:
            print(f'Fresh checker work retained at {work}', flush=True)
        else:
            shutil.rmtree(work, ignore_errors=True)

# Existing models reuse saved checks. New models first generate and fully check
# at tau=0.6; no-conf then consumes that exact report and those generations.
failed = []
for group in groups:
    checks = Path(args.source_root) / group / 'checks'
    prefixes = ['combinedcodes_sub', 'c2s_aug_sub'] if group == 'c2s_aug_sub' else [group]
    sources = [checks / f'results{prefix}{report_model}default-06-True.txt' for prefix in prefixes]
    sources += [Path(args.output_root) / group / 'checks' / 'active_conformance_threshold_0p6' /
                f'results{group}{report_model}default-06-True.txt']
    source = next((path for path in sources if path.is_file()), None)
    fresh = source is None or source.parent.name == 'active_conformance_threshold_0p6'
    if fresh:
        try:
            source = bootstrap(group)
        except Exception as exc:
            failed.append(f'{group}/generation-or-threshold: {exc}')
            print(f'FAILED: {failed[-1]}', file=sys.stderr, flush=True)
            continue
        if source is None:
            continue
    blocks = load_blocks(group, source)
    settings = [('active_no_conformance', 'logprob')] if fresh else [
        ('active_conformance_threshold_0p6', 'conformance'), ('active_no_conformance', 'logprob')]
    for setting, score in settings:
        output = Path(args.output_root) / group / 'checks' / setting
        jobs.append((group, source, blocks, setting, score, output))

print(f'Model: {mkey} ({model_path}); datasets: {", ".join(groups)}', flush=True)
for group, source, blocks, setting, score, output in jobs:
    try:
        print(f'\n=== {group} / {setting}: {len(blocks)} tasks ===', flush=True)
        inputs, source_copy = prepare(group, blocks, output)
        if args.prepare_only:
            continue
        env = dict(os.environ)
        env['PROBCHECKER_MODEL_PATH'] = str(model_path)
        env['PROBCHECKER_MKEY'] = mkey
        sizing = {'tensor_parallel_size': args.tp,
                  'gpu_memory_utilization': args.gpu_memory_utilization,
                  'distributed_executor_backend': 'mp'}
        if args.context_length is not None:
            sizing['max_model_len'] = args.context_length
        env['PROBCHECKER_VLLM_KWARGS'] = json.dumps(sizing)
        work = Path(tempfile.mkdtemp(prefix='ac-'))
        env['CHECKER_TMP_DIR'] = str(work)
        env['RAY_TMPDIR'] = str(work)
        report = output / source.name
        command = [sys.executable, '-u', 'checker.py', '--datasets', 'datasets',
                   '--combinedcodesdir', f'datasets/{group}', '--codedir', str(inputs),
                   '--active-from-check-file', str(source_copy), '--active-score', score,
                   '--selection-mode', 'active', '--checkerkwargs',
                   json.dumps({'prob_check': {'mkey': mkey, 'mode': 'default', 'onemsg': True}}),
                   '--outdir', str(output), '--outname', report.name, '--write']
        if score == 'conformance':
            command += ['--active-threshold', '0.6']
        if not args.force:
            command += ['--resume']
        try:
            run_checker(command, env, output / f'experiment-{mkey}.log', report)
        finally:
            if args.keep_work:
                print(f'Comparison/replay work retained at {work}', flush=True)
            else:
                shutil.rmtree(work, ignore_errors=True)
    except Exception as exc:
        failed.append(f'{group}/{setting}: {exc}')
        print(f'FAILED: {failed[-1]}', file=sys.stderr, flush=True)
if failed:
    sys.exit('\n'.join(failed))
print('All requested settings finished.', flush=True)
PY
