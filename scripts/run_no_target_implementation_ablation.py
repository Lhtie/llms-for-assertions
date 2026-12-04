#!/usr/bin/env python3
"""Run the balanced generation-body ablation through unchanged conf + active."""
import argparse
from collections import Counter
import csv
import hashlib
import json
import os
import re
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from llm import modelpaths
from prompting import transform


def prepare_inputs(destination, task_manifest):
    """Prepare unmodified inputs, with original implementations for the checker."""
    dataset = ROOT / 'datasets/ablation'
    with (dataset / 'manifest.csv').open() as stream:
        manifest = list(csv.DictReader(stream))
    with task_manifest.open() as stream:
        selection = list(csv.DictReader(stream))
    identity = lambda row: (row['group'], row['relative_file'], row['line'], row['description'])
    parent_ids = {identity(row) for row in manifest}
    selected_ids = {identity(row) for row in selection}
    if not selection or len(selected_ids) != len(selection) or not selected_ids <= parent_ids:
        raise ValueError('Selection must contain unique tasks from datasets/ablation/manifest.csv')
    selected_keys = {(str(Path(row['relative_file']).with_suffix('')).replace('/', '.'),
                      row['description'].strip()) for row in selection}
    expected = len(selection)
    with tempfile.TemporaryDirectory(prefix='ablation-dispatch-') as temporary:
        for source in sorted(dataset.rglob('*.java')):
            subprocess.run([
                sys.executable, str(ROOT / 'utils/dispatch.py'), '--infile', str(source),
                '--datasets', str(dataset), '--outdir', temporary, '--obsonly', '--write',
            ], cwd=ROOT, check=True, stdout=subprocess.DEVNULL)
        tasks = sorted(Path(temporary).glob('*onedown.java.*'))
        if len(tasks) != len(manifest):
            raise RuntimeError(f'Expected {len(manifest)} parent assertion tasks, got {len(tasks)}')
        selected = []
        for task in tasks:
            match = re.fullmatch(r'(.*?)([0-9]+)onedown\.java\.[0-9]+', task.name)
            marker = re.search(r'(?m)^\s*//\s*@@@\s*(.*)$', task.read_text())
            if match and marker and (match[1], marker[1].strip()) in selected_keys:
                selected.append(task)
        tasks = selected
        if len(tasks) != expected:
            raise RuntimeError(f'Expected {expected} selected tasks, matched {len(tasks)}')
        extra = {p.name for p in destination.glob('*onedown.java.*')} - {p.name for p in tasks}
        if extra:
            raise RuntimeError('Output inputs contain tasks outside selection; use a fresh output root')
        destination.mkdir(parents=True, exist_ok=True)
        for task in tasks:
            target = destination / task.name
            if target.exists() and target.read_bytes() != task.read_bytes():
                raise RuntimeError(f'Existing input differs: {target}; use a fresh output root')
            shutil.copyfile(task, target)
    return expected, dict(Counter(row['group'] for row in selection))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--model', choices=sorted(modelpaths), default='gpt-oss-api')
    parser.add_argument('--output-root', type=Path, default=Path('results/ablation/no_target_implementation_40'))
    parser.add_argument('--task-manifest', type=Path, default=Path('datasets/ablation/no_target_implementation_40.csv'),
                        help='Fixed selection from the parent 80-task manifest')
    parser.add_argument('--nsamples', type=int, default=5)
    parser.add_argument('--temp', type=float, default=0.6)
    parser.add_argument('--max-tokens', type=int, default=8192)
    parser.add_argument('--threshold', type=float, default=0.6)
    parser.add_argument('--limit', type=int, default=0)
    parser.add_argument('--prepare-only', action='store_true', help='Prepare original inputs and exact prompt preview without model/checker calls')
    args = parser.parse_args()
    if args.nsamples < 1 or args.max_tokens < 1 or args.limit < 0:
        parser.error('nsamples/max-tokens must be positive; limit nonnegative')
    os.chdir(ROOT)
    output = args.output_root.resolve()
    inputs = output / 'inputs'
    task_manifest = args.task_manifest.resolve()
    count, groups = prepare_inputs(inputs, task_manifest)
    shutil.copyfile(task_manifest, output / "selection.csv")
    tasks = sorted(inputs.glob('*onedown.java.*'))[:args.limit or None]
    if not tasks:
        parser.error('No tasks selected')
    # Check every prompt during preparation, before spending model resources.
    for task in tasks:
        transform(args.model, 'default', None, task.read_text(), 'java', True,
                  omit_target_body=True)
    model_name = modelpaths[args.model].split('/')[-1]
    experiment = output / model_name
    experiment.mkdir(parents=True, exist_ok=True)
    config = {
        'setting': 'no_target_implementation', 'model': args.model,
        'prompt': 'default', 'onemsg': True, 'nsamples': args.nsamples,
        'temp': args.temp, 'max_tokens': args.max_tokens,
        'threshold': args.threshold, 'selection': 'conformance+active',
        'total_tasks': count, 'source_groups': groups,
        'task_manifest': str(task_manifest),
        'task_manifest_sha256': hashlib.sha256(task_manifest.read_bytes()).hexdigest(),
        'input_sha256': {p.name: hashlib.sha256(p.read_bytes()).hexdigest()
                         for p in sorted(inputs.glob('*onedown.java.*'))},
    }
    config_path = experiment / 'experiment.json'
    if config_path.exists() and json.loads(config_path.read_text()) != config:
        parser.error('Experiment configuration changed; use a new --output-root')
    config_path.write_text(json.dumps(config, indent=2) + '\n')
    preview = transform(args.model, 'default', None, tasks[0].read_text(), 'java', True,
                        omit_target_body=True)
    (experiment / 'generation_prompt_example.json').write_text(json.dumps(
        {'input': str(tasks[0]), 'messages': preview}, indent=2) + '\n')
    baseline_preview = transform(args.model, 'default', None, tasks[0].read_text(), 'java', True)
    (experiment / 'generation_prompt_with_implementation.json').write_text(json.dumps(
        {'input': str(tasks[0]), 'messages': baseline_preview}, indent=2) + '\n')
    generation_root = output / 'generations'
    generation = generation_root / model_name / f'default-{args.temp}-True-no-target-implementation'
    report_dir = experiment / 'checks'
    report_dir.mkdir(exist_ok=True)
    # Isolate --limit, while leaving the same task names and original code intact.
    with tempfile.TemporaryDirectory(prefix='ablation-selected-') as selected_dir:
        selected = Path(selected_dir)
        for task in tasks:
            shutil.copyfile(task, selected / task.name)
        generate = [
            sys.executable, '-u', 'main.py', '--codedir', str(selected),
            '--resultdir', str(generation_root), '--modellist', args.model,
            '--prompt', 'default', '--temp', str(args.temp), '--nsamples', str(args.nsamples),
            '--max-tokens', str(args.max_tokens), '--omit-target-implementation',
            '--write', '--resume',
        ]
        kwargs = {'rdtp_check': {'mkey_backward': args.model, 'mkey_nli': args.model,
                                'threshold': args.threshold}}
        check = [
            sys.executable, '-u', 'checker.py', '--datasets', 'datasets/ablation',
            '--combinedcodesdir', 'datasets/ablation', '--codedir', str(selected),
            '--resultlist', str(generation), '--checklist', 'default',
            '--active-score', 'conformance', '--selection-mode', 'active',
            '--checkerkwargs', json.dumps(kwargs), '--outdir', str(report_dir),
            '--outname', 'conf_active.txt', '--write', '--resume',
        ]
        (experiment / 'commands.json').write_text(json.dumps({
            'generation': generate, 'checker': check,
            'note': 'Selected-input directory is temporary; persistent original inputs live in ../inputs.'
        }, indent=2) + '\n')
        print(f'Prepared {len(tasks)}/{count} tasks; sources: {groups}', flush=True)
        print(f'Generation prompt preview: {experiment / "generation_prompt_example.json"}', flush=True)
        print(f'Checker report: {report_dir / "conf_active.txt"}', flush=True)
        if args.prepare_only:
            return
        with tempfile.TemporaryDirectory(prefix='ablation-checker-') as work:
            env = dict(os.environ, CHECKER_TMP_DIR=work)
            subprocess.run(generate, cwd=ROOT, env=env, check=True)
            subprocess.run(check, cwd=ROOT, env=env, check=True)


if __name__ == '__main__':
    main()
