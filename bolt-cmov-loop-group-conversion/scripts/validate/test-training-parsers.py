"""Malformed evidence must never turn into a valid admission measurement."""
import importlib.util
from pathlib import Path
import tempfile
import unittest

training_script = Path(__file__).with_name('train-cmov-group.py')
if not training_script.exists():
    training_script = Path(__file__).resolve().parents[1] / 'train' / 'train-cmov-group.py'
spec = importlib.util.spec_from_file_location('training', training_script)
training = importlib.util.module_from_spec(spec)
spec.loader.exec_module(training)


class EvidenceChecks(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.path = Path(self.temp.name) / 'data'

    def parse_pmu(self, contents):
        self.path.write_text(contents)
        return training.branch_misses(self.path)

    def test_exact_user_counter(self):
        self.assertEqual(self.parse_pmu('# header\n123,,branch-misses:u,1000,100.00,,\n'), 123)

    def test_bad_counter_records(self):
        for text in ('', '123,,branch-misses,1000,100.00,,\n',
                     '<not supported>,,branch-misses:u,1000,100.00,,\n',
                     '123,,branch-misses:u,1000,98.99,,\n',
                     '123,,branch-misses:u,1000,nan,,\n',
                     '123,,branch-misses:u,1000,inf,,\n',
                     '123,,branch-misses:u,1000,101,,\n',
                     '123,,branch-misses:u,0,100,,\n',
                     '-1,,branch-misses:u,1000,100.00,,\n',
                     '1,,branch-misses:u,1000,100.00,,\n' * 2):
            with self.subTest(text=text), self.assertRaises(ValueError):
                self.parse_pmu(text)

    def test_loop_evidence(self):
        region = {'function': 'f', 'loop_branch': 0x39, 'block': 0x10, 'loop_exit': 0x3b}
        good = '1 f 39 1 f 10 0 1500\n1 f 39 1 f 3b 0 100\n'
        self.path.write_text(good)
        self.assertEqual(training.loop_counts(self.path, region), {16: 1500, 59: 100})
        for text in ('', good.splitlines()[0], good + good,
                     good.replace('1500', '-1'), good.replace('1 f 3b', '1 g 3b'),
                     good.replace('1 f 10', '1 f 11'), good.replace('39', '38')):
            with self.subTest(text=text), self.assertRaises(ValueError):
                self.path.write_text(text)
                training.loop_counts(self.path, region)

    def test_release_evidence(self):
        for ratios, expected in (([0.8] * 15, True), ([1.0] * 15, False),
                                 ([1.2] * 15, False), ([0.9] * 8 + [1.1] * 7, False)):
            with self.subTest(expected=expected, ratios=ratios):
                self.assertEqual(training.release_metric(ratios, 5, 0.01)['passed'], expected)

    def test_release_policy_rejects_reused_inputs(self):
        config = {'cpu': 3, 'training_arguments': ['1'], 'validation_arguments': [[2]],
                  'release_validation': {'rounds': 15, 'seed': 1, 'arguments': [[3], [4]]}}
        self.assertEqual(training.release_policy(config)['arguments'], [[3], [4]])
        for arguments in ([[1], [4]], [[2], ['4']], [[3], ['3']], [[3]], [[3], [False]]):
            config['release_validation']['arguments'] = arguments
            with self.subTest(arguments=arguments), self.assertRaises(ValueError):
                training.release_policy(config)


if __name__ == '__main__':
    unittest.main(verbosity=2)
