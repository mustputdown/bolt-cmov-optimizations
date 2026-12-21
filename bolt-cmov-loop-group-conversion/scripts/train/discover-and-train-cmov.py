"""Discover loop CMOV candidates and train independent one-region variants.

No region or instruction offset is supplied by the caller. If several variants
are admitted, publish the first in stable symbol/block order; do not combine
independently measured rewrites or claim this ordering maximizes performance.
"""
import argparse
import importlib.util
import json
from pathlib import Path
import shutil
import subprocess

spec = importlib.util.spec_from_file_location('training', Path(__file__).with_name('train-cmov-group.py'))
training = importlib.util.module_from_spec(spec)
spec.loader.exec_module(training)


def literal_regex(name):
    # LLVM uses POSIX extended regex, not Python's regex dialect.
    return '^' + ''.join('\\' + c if c in r'\.^$|()[]{}*+?' else c for c in name) + '$'


def execute(config, output):
    output.mkdir(parents=True, exist_ok=False)
    (output / 'config.json').write_text(json.dumps(config, indent=2))
    state = {'schema': 'cmov-group-auto-training-v1', 'status': 'running',
             'selection_policy': 'first admitted one-region variant in symbol/block/instruction order',
             'performance_scope': 'training distribution only; no unseen-input guarantee',
             'candidates': []}
    commands = []
    original = Path(config['original']).resolve()
    tool = Path(config['bolt']).resolve()
    hashes = {'original_sha256': training.digest(original), 'bolt_sha256': training.digest(tool)}
    state.update(hashes)

    def run(label, argv):
        argv = list(map(str, argv))
        entry = {'label': label, 'argv': argv}
        commands.append(entry)
        try:
            p = subprocess.run(argv, capture_output=True, timeout=config.get('timeout_seconds', 300))
            (output / (label + '.stdout')).write_bytes(p.stdout)
            (output / (label + '.stderr')).write_bytes(p.stderr)
            entry['exit_code'] = p.returncode
            p.check_returncode()
            return p.stdout
        except Exception as error:
            entry['error'] = str(error)
            raise
        finally:
            (output / 'commands.json').write_text(json.dumps(commands, indent=2))

    def publish(path):
        if training.digest(original) != hashes['original_sha256'] or training.digest(tool) != hashes['bolt_sha256']:
            raise ValueError('input or tool changed during discovery/training')
        shutil.copy2(path, output / 'selected.tmp')
        (output / 'selected.tmp').replace(output / 'selected.bolt')
        state['selected_sha256'] = training.digest(output / 'selected.bolt')

    try:
        if 'region' in config:
            raise ValueError('automatic mode does not accept a manually supplied region')
        if config.get('deterministic_self_checking_workload') is not True:
            raise ValueError('a deterministic self-checking workload is required')
        if not config.get('training_arguments') or not config.get('validation_arguments'):
            raise ValueError('training and independent validation inputs are required')
        policy = training.release_policy(config)
        if policy:
            state['performance_scope'] = 'declared release inputs only; no unseen-input guarantee'
        limit = config.get('max_candidates', 8)
        if type(limit) is not int or limit < 1:
            raise ValueError('max_candidates must be a positive integer')
        control = output / 'discovery-control'
        scanned = output / 'discovery-output'
        run('control-build', [tool, original, '--lite=0', '--cmov-conversion=false', '-o', control])
        legacy = [] if config.get('standalone_pass', False) else ['--cmov-conversion']
        log = run('discover', [tool, original, '--lite=0', *legacy,
                               '--cmov-group-discover', '-o', scanned])
        if training.allocated_sections(scanned) != training.allocated_sections(control):
            raise ValueError('discovery changed allocated sections or addresses')
        state['discovery_sections_equal_control'] = True
        candidates = []
        for line in log.splitlines():
            if not line.startswith(b'CMOV-GROUP-CANDIDATE: '):
                continue
            row = json.loads(line.removeprefix(b'CMOV-GROUP-CANDIDATE: '))
            if row.get('schema') != 'cmov-group-candidate-v1' or not isinstance(row.get('function'), str):
                raise ValueError('invalid candidate schema')
            if not row['function'] or any(c.isspace() for c in row['function']):
                raise ValueError('whitespace in symbol names is not supported by this fdata reader')
            for key in ('block', 'first', 'last', 'loop_branch', 'loop_exit'):
                if type(row.get(key)) is not int or row[key] < 0:
                    raise ValueError('invalid candidate offset: ' + key)
            if row.get('keep_fallthrough') is not True:
                raise ValueError('automatic training currently uses keep-fallthrough layout')
            candidates.append(row)
        candidates.sort(key=lambda row: (row['function'], row['block'], row['first'], row['last']))
        keys = [(row['function'], row['block'], row['first'], row['last']) for row in candidates]
        if len(set(keys)) != len(keys):
            raise ValueError('duplicate candidates')
        (output / 'candidates.json').write_text(json.dumps(candidates, indent=2))
        state['discovered_count'] = len(candidates)
        if len(candidates) > limit:
            raise ValueError('candidate count exceeds configured training limit; none were silently dropped')
        if not candidates:
            release_inputs = policy['arguments'] if policy else []
            for index, argv in enumerate([config['training_arguments'], *config['validation_arguments'], *release_inputs]):
                expected = run(f'original-{index}', [original, *argv])
                if run(f'control-{index}', [control, *argv]) != expected:
                    raise ValueError('control output differs from original')
            publish(control)
            state.update(status='no-candidates', selected_variant='discovery-control')
            return state
        admitted = []
        for index, row in enumerate(candidates):
            region = {k: row[k] for k in ('function', 'block', 'first', 'last',
                                          'loop_branch', 'loop_exit', 'keep_fallthrough')}
            region['function_regex'] = literal_regex(row['function'])
            candidate_config = dict(config, region=region)
            candidate_dir = output / f'candidate-{index:03d}'
            result = training.train(candidate_config, candidate_dir)
            state['candidates'].append({'index': index, 'region': region, 'result': result})
            if result['status'] == 'accepted':
                admitted.append(index)
        chosen = admitted[0] if admitted else 0
        selected = output / f'candidate-{chosen:03d}' / 'selected.bolt'
        publish(selected)
        state.update(status='accepted' if admitted else 'rejected', selected_candidate=chosen,
                     admitted_count=len(admitted), combined_rewrites=False)
        return state
    except Exception as error:
        # No automatic final output on a partial training failure. Per-candidate
        # directories may contain explicitly labelled, validated fallback files.
        state.update(status='failed-closed', reason=str(error))
        raise
    finally:
        (output / 'results.json').write_text(json.dumps(state, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--config', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    print(json.dumps(execute(json.loads(args.config.read_text()), args.output.resolve()), indent=2))
