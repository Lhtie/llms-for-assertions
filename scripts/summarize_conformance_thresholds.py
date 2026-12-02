#!/usr/bin/env python3
"""Summarize saved threshold runs; audit pair formulas without executing code.

Requires z3-solver. No generation, rescoring, or experiment reruns are performed.
SAT with uninterpreted observations is NOT a concrete Java counterexample.
"""
import argparse
import ast
import csv
import hashlib
import json
import re
from collections import Counter
from pathlib import Path

import z3

DATASETS = {'c2s_aug': 'C2S-Aug.', 'buggycodes': 'Buggy Code',
            'buggyasrts': 'Buggy Asrt.', 'naturalness': 'Manual NL'}
HEADER = re.compile(r'^########## (.*?) ##########\s*$', re.M)
PAIR = re.compile(r'r(\d+): (\d+) vs (\d+) -> (\d+) \(([^)]+)\)')
TOKEN = re.compile(r'\s*(<==>|==>|=>|&&|\|\||==|!=|<=|>=|>>>|>>|<<|'
                   r'\\[A-Za-z_]+|[A-Za-z_$][\w$]*|\d+|"(?:\\.|[^"\\])*"|'
                   r"'(?:\\.|[^'\\])'|[()\[\].,;?:!+*/%<>=&|^~-])")


def reports(path):
    text = path.read_text(errors='replace')
    headers = list(HEADER.finditer(text))
    return [(m.group(1), text[m.end():headers[i+1].start() if i+1 < len(headers) else len(text)])
            for i, m in enumerate(headers)]


def value(block, label):
    m = re.search(r'^' + re.escape(label) + r':\s*(\[[^\n]*?\])', block, re.M)
    return ast.literal_eval(m.group(1)) if m else None


class Unsupported(ValueError):
    pass


class Parser:
    precedence = {'<==>': 1, '=>': 2, '==>': 2, '||': 3, '&&': 4,
                  '|': 5, '^': 6, '&': 7, '==': 8, '!=': 8,
                  '<': 9, '<=': 9, '>': 9, '>=': 9, '<<': 10, '>>': 10,
                  '>>>': 10, '+': 11, '-': 11, '*': 12, '/': 12, '%': 12}

    def __init__(self, text):
        text = re.sub(r'^\s*assert\s+', '', text).strip()
        if text.endswith(';'):
            text = text[:-1]
        self.tokens, pos = [], 0
        while pos < len(text):
            if not text[pos:].strip():
                break
            m = TOKEN.match(text, pos)
            if not m:
                raise Unsupported('unrecognized syntax: ' + text[pos:pos+45])
            self.tokens.append(m.group(1))
            pos = m.end()
        self.pos = 0

    def peek(self):
        return self.tokens[self.pos] if self.pos < len(self.tokens) else ''

    def pop(self, expected=None):
        tok = self.peek()
        if not tok or expected is not None and tok != expected:
            raise Unsupported(f'expected {expected!r}, got {tok!r}')
        self.pos += 1
        return tok

    def expr(self, minimum=0):
        tok = self.pop()
        if tok in ('!', '-', '+', '~'):
            left = ('unary', tok, self.expr(13))
        elif tok == '(':
            left = self.expr()
            self.pop(')')
        elif tok in ('\\forall', '\\exists'):
            self.pop('int')
            name = self.pop()
            self.pop(';')
            guard = self.expr()
            self.pop(';')
            left = ('quant', tok, name, guard, self.expr())
        elif tok == '\\old':
            self.pop('(')
            left = ('old', self.expr())
            self.pop(')')
        elif tok in ('true', 'false'):
            left = ('bool', tok == 'true')
        elif tok.isdigit():
            left = ('num', int(tok))
        elif tok.startswith(('"', "'")):
            raise Unsupported('string/character literal semantics are not encoded')
        elif re.fullmatch(r'\\?[\w$]+', tok):
            left = ('var', tok)
        else:
            raise Unsupported('unexpected token ' + tok)
        while True:
            tok = self.peek()
            if tok == '.':
                self.pop()
                left = ('attr', left, self.pop())
            elif tok == '(':
                self.pop()
                args = []
                if self.peek() != ')':
                    args.append(self.expr())
                    while self.peek() == ',':
                        self.pop()
                        args.append(self.expr())
                self.pop(')')
                left = ('call', left, tuple(args))
            elif tok == '[':
                self.pop()
                index = self.expr()
                self.pop(']')
                left = ('index', left, index)
            elif tok == '?' and minimum == 0:
                self.pop()
                yes = self.expr()
                self.pop(':')
                left = ('if', left, yes, self.expr())
            elif tok in self.precedence and self.precedence[tok] >= minimum:
                self.pop()
                prec = self.precedence[tok]
                right = self.expr(prec if tok in ('=>', '==>') else prec+1)
                left = ('binary', tok, left, right)
            else:
                break
        return left

    def parse(self):
        result = self.expr()
        if self.peek():
            raise Unsupported('unconsumed token ' + self.peek())
        return result


class Encoding:
    """Shared old/new observation abstraction, with signed Java int arithmetic.

    Reference-valued terms use abstract 32-bit IDs. Calls/fields are UFs, not
    method bodies. Only library-independent logical equivalence is concluded;
    SAT involving these observations remains an abstract counterexample.
    """
    bool_methods = {'isEmpty', 'empty', 'contains', 'containsKey', 'containsValue',
                    'inSameSet', 'equals', 'add', 'remove', 'offer', 'hasNext'}
    int_methods = {'size', 'length', 'indexOf', 'lastIndexOf', 'numberOfSets',
                   'compareTo', 'cardinality', 'nextSetBit', 'previousSetBit'}

    def __init__(self, task):
        self.task = task
        self.types, self.terms, self.functions = {}, {}, {}
        self.abstract = False
        self.quantified = False

    def name(self, node):
        if node[0] == 'var':
            return node[1]
        if node[0] == 'attr':
            return self.name(node[1]) + '.' + node[2]
        return ''

    def kind(self, node):
        tag = node[0]
        if tag == 'old':
            return self.kind(node[1])
        if tag == 'bool' or tag == 'quant':
            return 'bool'
        if tag == 'num':
            return 'int'
        if tag == 'unary':
            return 'bool' if node[1] == '!' else 'int'
        if tag == 'binary':
            return 'bool' if node[1] in ('&&', '||', '=>', '==>', '<==>', '==', '!=', '<', '<=', '>', '>=') else 'int'
        if tag == 'call':
            method = self.name(node[1]).split('.')[-1]
            if method in self.bool_methods:
                return 'bool'
            if method == 'get' and '.BitSet' in self.task:
                return 'bool'
            if method in self.int_methods:
                return 'int'
        if tag == 'if':
            return self.kind(node[2]) or self.kind(node[3])
        return None

    def atom(self, key, kind, args=()):
        kind = kind or self.types.get(key, 'int')
        if key in self.types and self.types[key] != kind:
            raise Unsupported('inconsistent inferred sort for ' + str(key))
        self.types[key] = kind
        sort = z3.BoolSort() if kind == 'bool' else z3.BitVecSort(32)
        symbol = 's_' + hashlib.sha256(repr(key).encode()).hexdigest()[:20]
        if args:
            signature = (key, tuple(str(x.sort()) for x in args))
            if signature not in self.functions:
                self.functions[signature] = z3.Function(symbol, *[x.sort() for x in args], sort)
            return self.functions[signature](*args)
        if key not in self.terms:
            self.terms[key] = z3.Const(symbol, sort)
        return self.terms[key]

    def encode(self, node, expected=None, state='new', bound=None):
        bound = bound or {}
        tag = node[0]
        if tag == 'bool':
            return z3.BoolVal(node[1])
        if tag == 'num':
            return z3.BitVecVal(node[1], 32)
        if tag == 'old':
            return self.encode(node[1], expected, 'old', bound)
        if tag == 'var':
            name = node[1]
            if name in bound:
                return bound[name]
            if name == 'null':
                return z3.BitVecVal(0, 32)
            if name.startswith('\\') and name != '\\result':
                raise Unsupported('unsupported JML variable ' + name)
            return self.atom(('var', name), expected)
        if tag in ('attr', 'index', 'call'):
            self.abstract = True
            if tag == 'attr':
                receiver = self.encode(node[1], 'int', state, bound)
                return self.atom(('field', state, node[2]), expected, (receiver,))
            if tag == 'index':
                return self.atom(('array', state), expected, (
                    self.encode(node[1], 'int', state, bound),
                    self.encode(node[2], 'int', state, bound)))
            callee, arguments = node[1:]
            if callee[0] == 'attr':
                method = callee[2]
                owner_name = self.name(callee[1])
                if owner_name in ('java.util.Objects', 'Objects'):
                    if method != 'equals' or len(arguments) != 2:
                        raise Unsupported('unsupported Objects method')
                    return self.atom(('Objects.equals',), 'bool', tuple(
                        self.encode(a, 'int', state, bound) for a in arguments))
                receiver = self.encode(callee[1], 'int', state, bound)
            elif callee[0] == 'var':
                method = callee[1]
                receiver = self.encode(('var', 'this'), 'int', state, bound)
            else:
                raise Unsupported('unsupported call target')
            kind = self.kind(node) or expected
            if expected and kind and expected != kind:
                raise Unsupported('method sort mismatch: ' + method)
            args = [receiver] + [self.encode(a, self.kind(a), state, bound) for a in arguments]
            return self.atom(('method', state, method, len(arguments)), kind, tuple(args))
        if tag == 'unary':
            op = node[1]
            x = self.encode(node[2], 'bool' if op == '!' else 'int', state, bound)
            return {'!': lambda: z3.Not(x), '-': lambda: -x, '+': lambda: x, '~': lambda: ~x}[op]()
        if tag == 'if':
            kind = self.kind(node) or expected
            return z3.If(self.encode(node[1], 'bool', state, bound),
                         self.encode(node[2], kind, state, bound),
                         self.encode(node[3], kind, state, bound))
        if tag == 'quant':
            self.quantified = True
            var = z3.BitVec('bound_' + node[2] + '_' + str(len(bound)), 32)
            scope = dict(bound, **{node[2]: var})
            guard = self.encode(node[3], 'bool', state, scope)
            body = self.encode(node[4], 'bool', state, scope)
            return (z3.ForAll([var], z3.Implies(guard, body)) if node[1] == '\\forall'
                    else z3.Exists([var], z3.And(guard, body)))
        if tag == 'binary':
            op, left, right = node[1:]
            if op in ('&&', '||', '=>', '==>', '<==>'):
                kind = 'bool'
            elif op in ('==', '!='):
                kind = self.kind(left) or self.kind(right) or 'int'
            else:
                kind = 'int'
            a, b = self.encode(left, kind, state, bound), self.encode(right, kind, state, bound)
            if op in ('/', '%'):
                raise Unsupported('division/remainder exception domain is not encoded')
            if op in ('<<', '>>', '>>>'):
                b = b & z3.BitVecVal(31, 32)
            operations = {'&&': lambda: z3.And(a, b), '||': lambda: z3.Or(a, b),
                          '=>': lambda: z3.Implies(a, b), '==>': lambda: z3.Implies(a, b),
                          '<==>': lambda: a == b, '==': lambda: a == b, '!=': lambda: a != b,
                          '<': lambda: a < b, '<=': lambda: a <= b, '>': lambda: a > b, '>=': lambda: a >= b,
                          '+': lambda: a+b, '-': lambda: a-b, '*': lambda: a*b,
                          '&': lambda: a & b, '|': lambda: a | b, '^': lambda: a ^ b,
                          '<<': lambda: a << b, '>>': lambda: a >> b, '>>>': lambda: z3.LShR(a, b)}
            return operations[op]()
        raise Unsupported('unsupported AST: ' + str(node))


def check_pair(left, right, task, timeout, artifact):
    result = {'left_assert': left, 'right_assert': right}
    try:
        enc = Encoding(task)
        a, b = Parser(left).parse(), Parser(right).parse()
        aa, bb = enc.encode(a, 'bool'), enc.encode(b, 'bool')
        solver = z3.Solver()
        solver.set(timeout=timeout, random_seed=0)
        solver.add(z3.Xor(aa, bb))
        verdict = solver.check()
        result.update(status=str(verdict), abstract=enc.abstract, quantified=enc.quantified)
        if verdict == z3.sat:
            result['model'] = str(solver.model())
        elif verdict == z3.unknown:
            result['reason'] = solver.reason_unknown()
        result['symbols'] = {str(term): repr(key) for key, term in enc.terms.items()}
        result['functions'] = {str(func): repr(key) for key, func in enc.functions.items()}
        artifact.write_text('; A: ' + left.replace('\n', ' ') + '\n; B: ' + right.replace('\n', ' ') +
                            '\n; Uninterpreted observations; SAT is not a concrete Java witness.\n' + solver.to_smt2())
        result['smt_file'] = str(artifact)
    except (Unsupported, z3.Z3Exception, TypeError, KeyError) as exc:
        result.update(status='unsupported', reason=str(exc))
    return result


def log_pairs(path):
    """Return task -> completed pair traces, retaining the latest resumed task.

    Each top-level 'decision:' ends one comparison. Individual direction logs
    reveal GT execution even if two directions/rounds ultimately conflict.
    """
    if not path.exists() and path.name in ('experiment-gpt-oss.log', 'experiment-qwen.log'):
        path = path.with_name('experiment.log')
    if not path.exists():
        return {}
    entries, task, current, finished = {}, None, [], []
    for line in path.read_text(errors='replace').splitlines():
        if line.startswith('Active rerun: '):
            task, current, finished = line[len('Active rerun: '):], [], []
        elif task and line.startswith(task + ': active_tournament:'):
            entries[task] = finished
            task = None
        elif task:
            current.append(line)
            if line.startswith('decision: '):
                text = '\n'.join(current)
                finished.append({
                    'gt_executed': bool(re.search(r'ActiveLeft(?:PassRightFail|FailRightPass) chose candidate_', text)),
                   'gt_test_available': bool(re.search(r'ActiveLeft(?:PassRightFail|FailRightPass): (?:.*chose candidate_|.*replay tests did not)', text)),
                    'decision': line[len('decision: '):],
                })
                current = []
    return entries


def summarize_report(dataset, report, baseline_path, threshold, log_path, timeout_ms, smt_dir, cache, pairs):
    blocks = reports(report)
    baseline = reports(baseline_path)
    baseline_map = dict(baseline)
    assert {k for k, _ in blocks} == {k for k, _ in baseline}, f'Incomplete or mismatched tasks: {report}'
    logs = log_pairs(log_path) if log_path is not None else {}
    reconstruction_path = report.with_name(report.name+'.reconstruction.json')
    reconstruction = json.loads(reconstruction_path.read_text()) if reconstruction_path.exists() else None
    if reconstruction:
        assert reconstruction['complete_tasks'] == reconstruction['total_tasks'] == len(blocks)
        for task in reconstruction['tasks']:
            assert task['complete']
            logs[task['task']] = [dict(gt_executed=p['gt_executed'], gt_test_available=p['gt_executed'],
                                       origin=p['origin'], evidence=p['evidence'],
                                       left_index=p['left_index'], right_index=p['right_index']) for p in task['pairs']]
    supplemental_path = Path('results/summary/conformance_thresholds/qwen/gt_replay_audit/results.json')
    supplemental = {}
    if 'Qwen' in report.name and supplemental_path.exists():
        for item in json.loads(supplemental_path.read_text()):
            if item['status'] == 'complete':
                key = (item['task'], item['left_index'], item['right_index'], item['left_assert'], item['right_assert'])
                supplemental[key] = item
    correct = outputs = any_equiv = gt_min = gt_exact = gt_needed = logged = supplemental_count = 0
    duplicate_pool_entries = identical_pairs = 0
    counts = Counter()
    for task, block in blocks:
        eq = value(block, 'equiv_res')
        assert isinstance(eq, list), task
        for label in ('null_check', 'compile_check', 'validity_scores', 'conformance_scores', 'equiv_res'):
            assert value(block, label) == value(baseline_map[task], label), (task, label)
        any_equiv += any(x is True for x in eq)
        actual_threshold = re.search(r'^active_conformance_threshold: (\S+)', block, re.M)
        if threshold is not None:
            assert actual_threshold and float(actual_threshold.group(1)) == threshold, task
        else:
            assert re.search(r'^active_score_mode: logprob$', block, re.M), task
        final = re.search(r'^final_best_candidate:\s*\n  index: (\d+)', block, re.M)
        if final:
            index = int(final.group(1))
            outputs += 1
            correct += eq[index] is True
            stored = re.search(r'^  equivalence: (\S+)', block, re.M)
            assert stored and (stored.group(1) == 'True') == (eq[index] is True)
        matches = PAIR.findall(block)
        trace = logs.get(task)
        aligned = trace is not None and len(trace) == len(matches)
        if trace is not None and not aligned:
            raise ValueError(f'Pair/log mismatch: {task} {len(trace)} != {len(matches)}')
        assertions = Path(task.removesuffix('.check')+'.extract').read_text().split('-'*20)[:-1]
        pool = re.search(r'^active_candidates .*?: (.*)$', block, re.M)
        pool_indices = [int(x) for x in re.findall(r'(\d+):[^,]+', pool.group(1))] if pool else []
        duplicate_pool_entries += len(pool_indices) - len({assertions[i].strip() for i in pool_indices})
        for match_index, (round_, li, ri, winner, reason) in enumerate(matches):
            li, ri = int(li), int(ri)
            left, right = assertions[li].strip(), assertions[ri].strip()
            identical_pairs += left == right
            cache_key = (re.sub(r'\d+onedown.*', '', Path(task).name), *sorted((left, right)))
            if cache_key not in cache:
                digest = hashlib.sha256(repr(cache_key).encode()).hexdigest()[:20]
                cache[cache_key] = check_pair(left, right, task, timeout_ms, smt_dir/(digest+'.smt2'))
            analysis = cache[cache_key]
            counts[analysis['status']] += 1
            if analysis['status'] == 'sat' and not analysis['abstract']:
                counts['exact_sat'] += 1
            evidence = trace[match_index] if aligned else None
            if evidence and 'left_index' in evidence:
                assert (li, ri) == (evidence['left_index'], evidence['right_index'])
            supplementary = supplemental.get((task, li, ri, left, right)) if reconstruction else None
            if evidence and evidence['gt_executed'] is None and supplementary is not None:
                # Fill only missing observation metadata. Never replace the
                # historical active decision or the reconstructed winner.
                evidence = dict(evidence,
                                gt_executed=supplementary['gt_replay_completed'],
                                gt_test_available=supplementary['distinguishing_test_generated'],
                                origin='supplemental-fixed-pair-audit',
                                evidence={'historical': evidence['evidence'], 'supplemental': supplementary})
                supplemental_count += 1
            known_gt = evidence is not None and evidence['gt_executed'] is not None
            if known_gt:
                assert evidence['gt_executed'] or reason != 'active', task
                gt_exact += evidence['gt_executed']
                gt_needed += evidence['gt_test_available']
                logged += 1
            gt_min += evidence['gt_executed'] if known_gt else reason == 'active'
            pairs.append({'dataset': dataset, 'threshold': threshold, 'task': task,
                          'round': int(round_), 'left_index': li, 'right_index': ri,
                          'winner': int(winner), 'selection_reason': reason,
                          'gt_executed': evidence['gt_executed'] if evidence else None,
                          'gt_confirmed_lower_bound': reason == 'active',
                          **analysis, 'left_assert': left, 'right_assert': right,
                          'comparison_provenance': evidence.get('evidence') if evidence else None,
                          'comparison_origin': evidence.get('origin') if evidence else None})
    total = sum(counts[k] for k in ('sat', 'unsat', 'unknown', 'unsupported'))
    row = {'dataset': dataset, 'threshold': threshold, 'total': len(blocks),
           'outputs': outputs, 'correct': correct, 'any_equiv': any_equiv,
           'acc': correct/len(blocks), 'precision': correct/outputs if outputs else None,
           'recall': correct/any_equiv if any_equiv else None, 'pairs': total,
           'smt_sat': counts['sat'], 'smt_unsat': counts['unsat'],
           'smt_unknown': counts['unknown'], 'smt_unsupported': counts['unsupported'],
           'smt_exact_sat': counts['exact_sat'],
           'gt_pairs': gt_exact if logged == total else None,
           'gt_test_available_pairs': gt_needed if logged == total else None,
           'gt_pairs_lower_bound': gt_min, 'logged_pairs': logged,
           'duplicate_candidate_pool_entries': duplicate_pool_entries,
           'identical_text_pairs': identical_pairs,
           'reconstruction_audit': str(reconstruction_path) if reconstruction else None,
           'supplemental_gt_pairs': supplemental_count,
           'report': str(report)}
    return row


def setting_label(threshold):
    if threshold is None:
        return 'No conformance'
    return rf'$\tau={threshold:.1f}$' + (' (default)' if threshold == 0.6 else '')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', default='results/summary/conformance_thresholds')
    parser.add_argument('--timeout-ms', type=int, default=2000)
    model_mode = parser.add_mutually_exclusive_group()
    model_mode.add_argument('--qwen-only', action='store_true', help='Generate separate Qwen default vs no-conformance tables only')
    model_mode.add_argument('--gpt-oss-only', action='store_true', help='Update GPT-OSS threshold tables without touching Qwen files')
    args = parser.parse_args()
    if args.qwen_only:
        summarize_qwen(args)
        return
    out = Path(args.output)
    out.mkdir(parents=True, exist_ok=True)
    smt_dir = out/'smt'
    smt_dir.mkdir(exist_ok=True)
    rows, pairs, cache, report_sources = [], [], {}, []
    for dataset in DATASETS:
        for threshold in (None, 0.4, 0.5, 0.6, 0.7, 0.8):
            parent = Path('results')/dataset/'checks'
            if threshold is None:
                parent /= 'active_no_conformance'
            elif threshold != 0.6:
                parent /= f'active_conformance_threshold_{str(threshold).replace(".", "p")}'
            name = 'results' + ('' if dataset == 'c2s_aug' else dataset) + 'gpt-oss-120bdefault-06-True.txt'
            if threshold == 0.6 and (parent/'active_conformance_threshold_0p6'/name).exists():
                parent /= 'active_conformance_threshold_0p6'
            report = parent/name
            row = summarize_report(dataset, report, Path('results')/dataset/'checks'/name,
                                   threshold, parent/'experiment-gpt-oss.log' if parent != Path('results')/dataset/'checks' else None,
                                   args.timeout_ms, smt_dir, cache, pairs)
            row['setting'] = 'no_conformance' if threshold is None else 'conformance'
            rows.append(row)
            report_sources.append({'path': str(report), 'sha256': hashlib.sha256(report.read_bytes()).hexdigest()})
            print(f'{dataset} {threshold}: {row["correct"]}/{row["total"]}; pairs={row["pairs"]}; GT={row["gt_pairs"]}', flush=True)
            (out/'rows.json').write_text(json.dumps(rows, indent=2)+'\n')
    (out/'pair_audit.json').write_text(json.dumps(pairs, indent=2)+'\n')
    (out/'sources.json').write_text(json.dumps({'reports': report_sources, 'z3_version': z3.get_version_string(),
                                             'timeout_ms': args.timeout_ms}, indent=2)+'\n')
    with (out/'summary.csv').open('w', newline='') as fd:
        writer = csv.DictWriter(fd, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    table = [r'% Requires \usepackage{booktabs}', r'\begin{table*}[t]', r'\centering',
             r'\footnotesize', r'\setlength{\tabcolsep}{4pt}',
             r'\begin{tabular}{llrrrrrrrr}', r'\toprule',
             r'Dataset & Settings & Acc & Prec & Rec & Pairs & SMT SAT$^*$ & SMT UNSAT & Unresolved & GT pairs \\',
             r'\midrule']
    for i, row in enumerate(rows):
        if i and row['dataset'] != rows[i-1]['dataset']:
            table.append(r'\midrule')
        gt = str(row['gt_pairs']) if row['gt_pairs'] is not None else r'$\geq ' + str(row['gt_pairs_lower_bound'])+'$'
        threshold = setting_label(row['threshold'])
        percentages = [f'{100*row[k]:.1f}\\%' for k in ('acc', 'precision', 'recall')]
        table.append(' & '.join([DATASETS[row['dataset']], threshold, *percentages, str(row['pairs']),
                                 str(row['smt_sat']), str(row['smt_unsat']),
                                 str(row['smt_unknown']+row['smt_unsupported']), gt])+r' \\')
    table += [r'\bottomrule', r'\end{tabular}',
              r'\caption{Conformance threshold sensitivity for GPT-OSS-120B. No conformance uses logprob ranking and fallback without conformance filtering; all settings use active selection. Acc: equivalent final outputs / all tasks; Prec: equivalent final outputs / outputs; Rec: equivalent final outputs / tasks with at least one equivalent candidate. Candidate correctness uses existing checker labels. Pairs counts tournament comparisons, excluding byes. SMT checks $A\oplus B$ with shared old/new observations, signed 32-bit arithmetic and uninterpreted Java calls/fields; no implementation is encoded. $^*$SAT denotes an abstract difference, not necessarily a realizable Java counterexample. UNSAT proves equivalence within the encoded model. Unresolved includes unsupported formulas and solver unknown/timeouts. GT pairs counts comparisons with at least one completed GT replay; absent logs give lower bounds from active decisions. Default $0.6$ reports use a deduplicated reconstruction of the tournament from saved exact-text pair observations; missing comparisons alone are rerun. Reused observations without detailed logs retain GT lower bounds.}',
              r'\label{tab:conformance-thresholds}', r'\end{table*}']
    totals = []
    for threshold in (None, 0.4, 0.5, 0.6, 0.7, 0.8):
        group = [r for r in rows if r['threshold'] == threshold]
        total_row = {'threshold': threshold, 'setting': 'no_conformance' if threshold is None else 'conformance'}
        for key in ('total', 'outputs', 'correct', 'any_equiv', 'pairs', 'smt_sat', 'smt_unsat', 'smt_unknown', 'smt_unsupported', 'gt_pairs_lower_bound'):
            total_row[key] = sum(r[key] for r in group)
        total_row.update(acc=total_row['correct']/total_row['total'],
                         precision=total_row['correct']/total_row['outputs'],
                         recall=total_row['correct']/total_row['any_equiv'],
                         gt_pairs=sum(r['gt_pairs'] for r in group) if all(r['gt_pairs'] is not None for r in group) else None)
        totals.append(total_row)
    (out/'totals.json').write_text(json.dumps(totals, indent=2)+'\n')
    table += ['', r'\begin{table*}[t]', r'\centering', r'\footnotesize',
              r'\begin{tabular}{lrrrrrrrr}', r'\toprule',
              r'Settings & Acc & Prec & Rec & Pairs & SMT SAT$^*$ & SMT UNSAT & Unresolved & GT pairs \\', r'\midrule']
    for row in totals:
        gt = str(row['gt_pairs']) if row['gt_pairs'] is not None else r'$\geq '+str(row['gt_pairs_lower_bound'])+'$'
        table.append(' & '.join([setting_label(row['threshold']),
                                 *[f'{100*row[k]:.1f}\\%' for k in ('acc', 'precision', 'recall')],
                                 *[str(row[k]) for k in ('pairs', 'smt_sat', 'smt_unsat')],
                                 str(row['smt_unknown']+row['smt_unsupported']), gt])+r' \\')
    table += [r'\bottomrule', r'\end{tabular}',
              r'\caption{Micro-averaged results over all 691 tasks. Definitions and limitations follow Table~\ref{tab:conformance-thresholds}; the any-equivalent denominator is 607 tasks.}',
              r'\label{tab:conformance-thresholds-total}', r'\end{table*}']
    uses_reconstruction = any(r['threshold'] == 0.6 and r['reconstruction_audit'] for r in rows)
    if not uses_reconstruction:
        table = [line.replace(
            'Default $0.6$ reports use a deduplicated reconstruction of the tournament from saved exact-text pair observations; missing comparisons alone are rerun. Reused observations without detailed logs retain GT lower bounds.',
            'Default $0.6$ uses the latest saved deduplicated run and its per-pair runtime log.') for line in table]
    (out.parent/'conformance_thresholds.tex').write_text('\n'.join(table)+'\n')
    conflicts = [p for p in pairs if p['status'] == 'unsat' and p['gt_executed']]
    (out/'smt_gt_disagreements.json').write_text(json.dumps(conflicts, indent=2)+'\n')
    notes = '''GPT-OSS no-conformance and threshold analysis (saved results only)

Accuracy/precision/recall reuse existing equiv_res labels, which are finite-test
labels, not SMT-proven equivalence to GT. Recall's denominator is any True in
equiv_res, regardless of candidate validity/conformance. No result is rewritten.

0.6 prefers the deduplicated reconstruction in active_conformance_threshold_0p6
when available. It reuses saved pair observations for the same task and assertion
texts; cached unknown decisions remain unknown and score fallback is recomputed.
No-conformance reads active_no_conformance and uses saved logprob ranking/fallback.
Other settings use the corresponding threshold directory. Candidate-check arrays
are checked against the original default report. Byes are excluded from counts.
Reconstruction provenance is in the report's .reconstruction.json sidecar; GT
counts can remain lower bounds when the reused observations lacked runtime logs.

SMT queries check XOR(A,B), independent of method bodies and transitions.
Both formulas share each parameter, return value, and method/field UF; old and
new observations are separate, with the same state convention on both sides.
Signed int arithmetic uses 32-bit bitvectors; unsupported syntax is explicit.
Java calls, including equals, are uninterpreted observations: container laws,
null exceptions, object identity/value relationships, heap constraints and
full Java execution semantics are NOT encoded. SAT is therefore an ABSTRACT
counterexample, NOT a confirmed Java semantic difference. UNSAT is equivalence
in this model, not a claim that the project's Java lowering agrees with it.
Unsupported and solver unknown remain unresolved and are not counted equivalent.

GT pairs counts unique tournament comparisons with a logged completed GT
replay in any direction or round. Multiple replays in a pair count once; this
is not a count of individual Java tests. gt_test_available_pairs also counts
targeted replay-test compile/run failures. Runs without detailed logs provide
only a lower bound from conclusive active decisions, since conflicting GT
decisions can end as unknown. No witness/test count is inferred from SMT SAT.

Some logically equivalent formulas nevertheless have GT-replay logs (see
smt_gt_disagreements.json); this is evidence of a formula/Java-lowering or test
semantics discrepancy, not proof that a GT replay establishes non-equivalence.
The BitSet example's formulas are propositional equivalents at every index.

Artifacts: rows.json/summary.csv have exact denominators; pair_audit.json contains
each comparison and formulas, SMT verdict/model/symbol mapping and GT evidence;
smt/ contains reproducible SMT-LIB queries; sources.json records report hashes.
'''
    if not uses_reconstruction:
        notes = notes.replace('0.6 prefers the deduplicated reconstruction in active_conformance_threshold_0p6\nwhen available. It reuses saved pair observations for the same task and assertion\ntexts; cached unknown decisions remain unknown and score fallback is recomputed.',
                              '0.6 uses the latest saved run in active_conformance_threshold_0p6 and its\nper-pair runtime log. No reconstruction sidecar is present for this run.')
    (out/'README.txt').write_text(notes)
    total_text = '\n'.join(table[table.index('', table.index(r'\end{table*}'))+1:])+'\n'
    total_text = total_text.replace('Definitions and limitations follow Table~\\ref{tab:conformance-thresholds}; the any-equivalent denominator is 607 tasks.',
        'No conformance uses logprob ranking/fallback without conformance filtering; all settings use active selection. Acc is equivalent final outputs / all tasks, Prec is equivalent final outputs / outputs, and Rec is equivalent final outputs / 607 tasks with an equivalent candidate. SMT SAT$^*$ denotes abstract differences under uninterpreted Java observations, not confirmed Java counterexamples; UNSAT denotes equivalence within that model. Unresolved includes unsupported formulas and solver unknown. GT pairs counts comparisons with GT-replay evidence, with lower bounds where original runtime logs are missing. The default 0.6 tournament was reconstructed with deduplication using saved exact-text pair observations; missing pairs alone were rerun.')
    if not uses_reconstruction:
        total_text = total_text.replace('The default 0.6 tournament was reconstructed with deduplication using saved exact-text pair observations; missing pairs alone were rerun.',
                                        'The default 0.6 row uses the latest saved deduplicated run and its complete runtime log.')
    (out.parent/'conformance_thresholds_total.tex').write_text('% Requires \\usepackage{booktabs}\n'+total_text)
    if not args.gpt_oss_only:
        summarize_qwen(args)


def summarize_qwen(args):
    out = Path(args.output)/'qwen'
    out.mkdir(parents=True, exist_ok=True)
    smt_dir = out/'smt'
    smt_dir.mkdir(exist_ok=True)
    rows, pairs, sources, cache = [], [], [], {}
    for dataset in DATASETS:
        name = 'results' + ('' if dataset == 'c2s_aug' else dataset) + 'Qwen25-Coder-32B-Instructdefault-06-True.txt'
        baseline = Path('results')/dataset/'checks'/name
        for setting in ('default', 'no_conformance'):
            parent = baseline.parent if setting == 'default' else baseline.parent/'active_no_conformance'
            if setting == 'default' and (baseline.parent/'active_conformance_threshold_0p6'/name).exists():
                parent = baseline.parent/'active_conformance_threshold_0p6'
            report = parent/name
            first_pair = len(pairs)
            row = summarize_report(dataset, report, baseline,
                                   0.6 if setting == 'default' else None,
                                   None if setting == 'default' else parent/'experiment-qwen.log',
                                   args.timeout_ms, smt_dir, cache, pairs)
            row.update(model='Qwen2.5-Coder-32B-Instruct', setting=setting)
            for pair in pairs[first_pair:]:
                pair.update(model=row['model'], setting=setting)
            rows.append(row)
            sources.append({'path': str(report), 'sha256': hashlib.sha256(report.read_bytes()).hexdigest()})
            print(f'Qwen {dataset} {setting}: {row["correct"]}/{row["total"]}; pairs={row["pairs"]}; GT={row["gt_pairs"]}', flush=True)
    totals = []
    for setting in ('default', 'no_conformance'):
        group = [r for r in rows if r['setting'] == setting]
        row = {'model': 'Qwen2.5-Coder-32B-Instruct', 'setting': setting}
        for key in ('total', 'outputs', 'correct', 'any_equiv', 'pairs', 'smt_sat', 'smt_unsat',
                    'smt_unknown', 'smt_unsupported', 'gt_pairs_lower_bound',
                    'duplicate_candidate_pool_entries', 'identical_text_pairs', 'supplemental_gt_pairs'):
            row[key] = sum(r[key] for r in group)
        row.update(acc=row['correct']/row['total'], precision=row['correct']/row['outputs'],
                   recall=row['correct']/row['any_equiv'],
                   gt_pairs=sum(r['gt_pairs'] for r in group) if all(r['gt_pairs'] is not None for r in group) else None,
                   gt_test_available_pairs=sum(r['gt_test_available_pairs'] for r in group) if all(r['gt_test_available_pairs'] is not None for r in group) else None)
        totals.append(row)
    for filename, data in (('rows.json', rows), ('totals.json', totals), ('pair_audit.json', pairs),
                           ('sources.json', {'reports': sources, 'z3_version': z3.get_version_string(), 'timeout_ms': args.timeout_ms,
                            'supplemental_gt_audit': {'path': str(out/'gt_replay_audit/results.json'),
                              'sha256': hashlib.sha256((out/'gt_replay_audit/results.json').read_bytes()).hexdigest()}
                              if (out/'gt_replay_audit/results.json').exists() else None}),
                           ('smt_gt_disagreements.json', [p for p in pairs if p['status'] == 'unsat' and p['gt_executed']])):
        (out/filename).write_text(json.dumps(data, indent=2)+'\n')
    with (out/'summary.csv').open('w', newline='') as fd:
        writer = csv.DictWriter(fd, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)

    def render(data, aggregate=False):
        columns = 'lrrrrrrrr' if aggregate else 'llrrrrrrrr'
        headers = r'Setting & Acc & Prec & Rec & Pairs & SMT SAT$^*$ & SMT UNSAT & Unresolved & GT pairs \\'
        lines = [r'% Requires \usepackage{booktabs}', r'\begin{table*}[t]', r'\centering', r'\footnotesize',
                 r'\setlength{\tabcolsep}{4pt}', r'\begin{tabular}{'+columns+'}', r'\toprule',
                 headers if aggregate else 'Dataset & '+headers, r'\midrule']
        for i, row in enumerate(data):
            if not aggregate and i and i % 2 == 0:
                lines.append(r'\midrule')
            gt = str(row['gt_pairs']) if row['gt_pairs'] is not None else r'$\geq '+str(row['gt_pairs_lower_bound'])+'$'
            setting = r'Default ($\tau=0.6$)' if row['setting'] == 'default' else 'No conformance'
            cells = ([] if aggregate else [DATASETS[row['dataset']]]) + [setting,
                     *[f'{100*row[k]:.1f}\\%' for k in ('acc', 'precision', 'recall')],
                     *[str(row[k]) for k in ('pairs', 'smt_sat', 'smt_unsat')],
                     str(row['smt_unknown']+row['smt_unsupported']), gt]
            lines.append(' & '.join(cells)+r' \\')
        lines += [r'\bottomrule', r'\end{tabular}']
        scope = 'Micro-averaged results over all 691 tasks.' if aggregate else 'Results on the four datasets.'
        caption = (r'Conformance ablation for Qwen2.5-Coder-32B-Instruct. '+scope+
                   r' Default uses conformance filtering and ranking; No conformance uses logprob ranking/fallback without a conformance threshold. Both use active selection. Acc is equivalent final outputs / all tasks, Prec is equivalent final outputs / outputs, and Rec is equivalent final outputs / tasks with an equivalent candidate; correctness reuses existing checker labels. Pairs excludes byes. SMT checks $A\oplus B$ using shared old/new observations and uninterpreted methods/fields, independently of code. $^*$SAT is an abstract difference, not a confirmed Java counterexample; UNSAT denotes equivalence within the encoded model. Unresolved includes unsupported formulas and solver unknown. GT pairs counts comparisons with at least one completed GT replay; missing logs give lower bounds. Default reports use deduplicated tournaments reconstructed from saved exact-text pair observations; missing comparisons alone are rerun. Cached unknowns remain unknown and score fallback is recomputed. GT coverage includes historical observations and supplemental fixed-pair reruns where historical traces were missing. Supplemental searches leave tournament selections and accuracy metrics unchanged; their outcomes do not recover the lost historical execution trace.')
        audit_summary = out/'gt_replay_audit/summary.json'
        if audit_summary.exists():
            failed_searches = json.loads(audit_summary.read_text())['total']['rerun_no_completed_search']
            if failed_searches:
                caption += (' One supplemental comparison failed before test generation and did not execute GT replay.' if failed_searches == 1 else f' {failed_searches} supplemental comparisons failed before test generation and did not execute GT replay.')
        lines += [r'\caption{'+caption+'}', r'\label{tab:qwen-conformance'+('-total' if aggregate else '')+'}', r'\end{table*}']
        return '\n'.join(lines)+'\n'

    summary = Path(args.output).parent
    (summary/'qwen_conformance_comparison.tex').write_text(render(rows)+'\n'+render(totals, True))
    (summary/'qwen_conformance_comparison_total.tex').write_text(render(totals, True))
    (out/'README.txt').write_text(
        'Qwen default versus no-conformance: saved results only.\n'
        'All task IDs and candidate-check arrays are checked against the default report.\n'
        'Default prefers deduplicated reconstructed reports; pair sources are retained in audit sidecars.\n'
        'Missing replay observations are filled by supplemental fixed-pair reruns when available; this measures fresh search behavior, not the lost historical trace.\n'
        'No-conformance GT counts use aligned experiment.log traces, including conflicting decisions.\n'
        'SMT SAT is only a difference in the uninterpreted-observation abstraction; it is not\n'
        'a concrete Java witness. Unsupported formulas are never counted equivalent.\n'
        'Both settings now deduplicate assertion text. Cached unknown comparisons remain unknown.\n'
        'No model or Java test is run. Original reports and GPT-OSS tables are unchanged.\n')


if __name__ == '__main__':
    main()
