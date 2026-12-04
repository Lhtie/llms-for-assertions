"""Regression checks for NL adaptation, transport recovery, and real Java validation."""
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
from baseline.fun2spec import run_java as runner
from baseline.fun2spec.report_results import load_selected

CODE = r'''package sample;
public class Counter {
    private int count;
    public Counter() {}
    public int size() { return count; }
    public void increment() {
        count++;
        // @@@ The size increases by one.
        // assert this.size() == \old(this.size()) + 1;
    }
}
'''


class Fun2SpecTests(unittest.TestCase):
    def test_prompt_targets_nl_without_ground_truth(self):
        prompt = runner.build_fun2spec_prompt(CODE)[0]['content']
        self.assertIn('The size increases by one.', prompt)
        self.assertNotIn('// assert', prompt)
        self.assertIn('not a complete specification', prompt)

    def test_multiline_and_literals(self):
        assertion = runner.extract_fun2spec_postcondition(
            'POST(size() == \\old(size()) + 1 &&\n ")size()".equals(")size()"))')
        normalized = runner.normalize_assertion(CODE, assertion)
        self.assertIn('this.size() == \\old(this.size()) + 1', normalized)
        self.assertIn('")size()".equals(")size()")', normalized)
        self.assertNotIn('\n', normalized)

    def test_api_retry(self):
        class ServiceUnavailable(Exception):
            status_code = 503
        with patch.object(runner, 'run_model', side_effect=[ServiceUnavailable(), 'POST(this.size() > 0)']) as call, patch.object(runner.time, 'sleep'):
            self.assertEqual(runner.generate_with_retry('gpt-oss-api', None, None, None, [], .6, 4096), 'POST(this.size() > 0)')
            self.assertEqual(call.call_count, 2)

    def test_real_java_validation(self):
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / 'sample'
            source.mkdir()
            (source / 'Counter.java').write_text(CODE)
            def validate(assertion):
                assertion = runner.normalize_assertion(CODE, assertion)
                return runner.validate_candidate(CODE, assertion, 'Counter.java.1', Path(directory), source, 1)
            self.assertIsNone(validate(r'assert size() == \old(size()) + 1;'))
            self.assertTrue(validate(r'assert size() == \old(size());').startswith('Randoop test validation:'))
            self.assertIn('Only int', validate(r'assert (\forall Object x; true; true);'))
            self.assertTrue(validate('assert true;').startswith('trivial candidate:'))
            self.assertIn('cannot find symbol', validate('assert missing() == 1;'))

    def test_generation_failure_can_resume_and_helper_is_ignored(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            inputs = root / 'inputs'
            inputs.mkdir()
            (inputs / 'sample.Counter1onedown.java.1').write_text(CODE)
            (inputs / 'sample.Counter1.java.0').write_text('helper without annotation')
            argv = ['run_java.py', '--codedir', str(inputs), '--resultdir', str(root / 'results'),
                    '--modellist', 'gpt-oss-api', '--write', '--max-retries', '1']
            with patch.object(sys, 'argv', argv), patch.object(runner, 'load_model', return_value=(None, None, None)), patch.object(runner, 'generate_with_retry', side_effect=RuntimeError('service unavailable')):
                runner.main()
            summaries = list((root / 'results').rglob('*.fun2spec.json'))
            self.assertEqual(len(summaries), 1)
            self.assertEqual(json.loads(summaries[0].read_text())['attempts'], [])
            with patch.object(sys, 'argv', argv + ['--resume']), patch.object(runner, 'load_model', return_value=(None, None, None)), patch.object(runner, 'generate_with_retry', return_value='POST(size() > 0)'), patch.object(runner, 'validate_candidate', return_value=None):
                runner.main()
            saved = json.loads(summaries[0].read_text())
            self.assertEqual(saved['selected_attempt'], 0)
            self.assertEqual(saved['attempts'][0]['assertion'], 'assert this.size() > 0;')
            self.assertNotIn('generation_error', saved)

    def test_compile_fallback_is_explicit_and_missing_tasks_count(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            inputs = root / 'inputs'
            inputs.mkdir()
            (inputs / 'sample.Counter1onedown.java.1').write_text(CODE)
            (inputs / 'sample.Counter2onedown.java.2').write_text(CODE)
            argv = ['run_java.py', '--codedir', str(inputs), '--resultdir', str(root / 'results'),
                    '--modellist', 'gpt-oss-api', '--write', '--max-retries', '1',
                    '--codelist', '1', '--keep-compile-fallback']
            with patch.object(sys, 'argv', argv), patch.object(runner, 'load_model', return_value=(None, None, None)), patch.object(runner, 'generate_with_retry', side_effect=['POST(size() > 0)', 'POST(true)']), patch.object(runner, 'validate_candidate', side_effect=['Randoop test validation: intentional code bug', 'trivial candidate: constant truth']):
                runner.main()
            summary = next((root / 'results').rglob('*.fun2spec.json'))
            saved = json.loads(summary.read_text())
            self.assertEqual(saved['selected_attempt'], 0)
            self.assertEqual(saved['selection_status'], 'compile-only')
            self.assertFalse(saved['attempts'][0]['test_valid'])
            self.assertTrue(saved['attempts'][0]['compile_valid'])
            selected = load_selected(summary.parent, inputs)
            self.assertEqual(len(selected), 2)
            self.assertEqual(selected['1'][1], 'assert this.size() > 0;')
            self.assertIsNone(selected['2'][1])

    def test_resume_rejects_old_checkpoint(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            inputs = root / 'inputs'
            inputs.mkdir()
            filename = 'sample.Counter1onedown.java.1'
            (inputs / filename).write_text(CODE)
            output = root / 'results' / 'gpt-oss-120b' / 'fun2spec-0.0'
            output.mkdir(parents=True)
            checkpoint = output / (filename + '.fun2spec.json')
            checkpoint.write_text('{"attempts": []}')
            argv = ['run_java.py', '--codedir', str(inputs), '--resultdir', str(root / 'results'),
                    '--modellist', 'gpt-oss-api', '--write', '--resume']
            with patch.object(sys, 'argv', argv), patch.object(runner, 'load_model', return_value=(None, None, None)):
                with self.assertRaisesRegex(RuntimeError, 'different implementation'):
                    runner.main()
            self.assertEqual(checkpoint.read_text(), '{"attempts": []}')


if __name__ == '__main__':
    unittest.main()
