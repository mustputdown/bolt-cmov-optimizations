"""Train and apply one explicitly selected CMOV group (Linux, Python 3.10+).

No automatic candidate discovery or universal performance guarantee is implied.
The workload must be deterministic and self-checking; equal stdout and exact
loop counts are replay checks, not a proof of deterministic internal behaviour.
Each invocation requires a new output directory and records all subprocesses.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import random
import shutil
import statistics
import struct
import subprocess
import time


def digest(path):
    with Path(path).open('rb') as stream:
        h = hashlib.sha256()
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(block)
        return h.hexdigest()


def allocated_sections(path):
    data = Path(path).read_bytes()
    if data[:6] != b'\x7fELF\x02\x01':
        raise ValueError('only ELF64 little-endian inputs are supported')
    header = struct.unpack_from('<16sHHIQQQIHHHHHH', data)
    if header[2] != 62:
        raise ValueError('only x86-64 inputs are supported')
    sections = [struct.unpack_from('<IIQQQQIIQQ', data, header[6] + i * header[11])
                for i in range(header[12])]
    strings = sections[header[13]]
    names = data[strings[4]:strings[4] + strings[5]]
    return [(names[s[0]:].split(b'\0', 1)[0].decode(), s[1], s[2], s[3], s[5], s[8],
             None if s[1] == 8 else hashlib.sha256(data[s[4]:s[4] + s[5]]).hexdigest())
            for s in sections if s[2] & 2]


def loop_counts(path, region):
    rows = {}
    for line in Path(path).read_text().splitlines():
        fields = line.split()
        if len(fields) != 8 or fields[0:2] != ['1', region['function']]:
            continue
        if int(fields[2], 16) != region['loop_branch']:
            continue
        if fields[3:5] != ['1', region['function']]:
            raise ValueError('loop edge leaves the selected function')
        target = int(fields[5], 16)
        count = int(fields[7])
        if target in rows or count < 0:
            raise ValueError('duplicate edge or negative instrumentation count')
        rows[target] = count
    if set(rows) != {region['block'], region['loop_exit']} or sum(rows.values()) <= 0:
        raise ValueError('missing or unexpected exact loop edges')
    return rows


def pmu_count(path, event):
    values = []
    for line in Path(path).read_text().splitlines():
        fields = line.split(',')
        if len(fields) >= 5 and fields[2].strip() == event + ':u':
            if not 99 <= float(fields[4]) <= 100 or int(fields[3]) <= 0:
                raise ValueError('invalid PMU runtime or running percentage')
            values.append(int(fields[0]))
    if len(values) != 1 or values[0] < 0:
        raise ValueError('missing, duplicate, or unsupported PMU counter')
    return values[0]


def branch_misses(path):
    return pmu_count(path, 'branch-misses')


def release_policy(config):
    if 'release_validation' not in config:
        return None
    policy = config['release_validation']
    if not isinstance(policy, dict) or set(policy) != {'rounds', 'seed', 'arguments'}:
        raise ValueError('release_validation requires rounds, seed and arguments')
    rounds, seed, inputs = policy['rounds'], policy['seed'], policy['arguments']
    if type(rounds) is not int or not 15 <= rounds <= 100 or type(seed) is not int:
        raise ValueError('release validation requires 15 to 100 rounds and an integer seed')
    if type(config.get('cpu')) is not int or config['cpu'] < 0:
        raise ValueError('release validation requires a fixed CPU')
    if not isinstance(inputs, list) or not 2 <= len(inputs) <= 16 or any(
            not isinstance(argv, list) or not all(type(arg) in (int, str) for arg in argv)
            for argv in inputs):
        raise ValueError('release validation requires 2 to 16 lists of scalar arguments')
    keys = [tuple(map(str, argv)) for argv in inputs]
    prior = {tuple(map(str, config['training_arguments'])),
             *(tuple(map(str, argv)) for argv in config['validation_arguments'])}
    if len(set(keys)) != len(keys) or set(keys) & prior:
        raise ValueError('release arguments must be distinct from each other and prior inputs')
    return policy


def release_metric(ratios, seed, tail):
    rng = random.Random(seed)
    draws = sorted(statistics.median(rng.choices(ratios, k=len(ratios))) for _ in range(10000))
    upper = draws[min(len(draws) - 1, int((1 - tail) * len(draws)))]
    return {'median_candidate_over_control': statistics.median(ratios),
            'upper_candidate_over_control': upper, 'passed': upper < 1}


def validate_release(policy, output, run, original, control, candidate, perf):
    """Measure one fixed candidate and the exact control on each held-out input."""
    binaries = {'control': control, 'candidate': candidate}
    hashes = {name: digest(path) for name, path in binaries.items()}
    rng = random.Random(policy['seed'])
    # One-sided 95% family-level target across both metrics and all inputs.
    tail = 0.05 / (2 * len(policy['arguments']))
    evidence = {'binary_sha256': hashes, 'cases': [], 'rounds': policy['rounds'],
                'family_alpha': 0.05, 'per_metric_alpha': tail,
                'method': 'paired ratios, median, 10000 percentile bootstrap draws'}
    for index, arguments in enumerate(policy['arguments']):
        label = f'release-{index}'
        expected = run(label + '-original', [original, *arguments])
        for mode, binary in binaries.items():
            if run(f'{label}-{mode}-warmup', [binary, *arguments]) != expected:
                raise ValueError(label + ': output differs from original')
        orders = [tuple(binaries), tuple(reversed(binaries))] * (policy['rounds'] // 2)
        if policy['rounds'] % 2:
            orders.append(rng.choice(orders))
        rng.shuffle(orders)
        samples = []
        for round_index, order in enumerate(orders):
            pair = {}
            for mode in order:
                stem = f'{label}-{round_index}-{mode}'
                counters = output / (stem + '.csv')
                stdout, elapsed = run(stem, [perf, 'stat', '-x', ',', '--no-big-num',
                    '-e', 'cycles:u,branch-misses:u', '-o', counters, '--',
                    binaries[mode], *arguments], timed=True)
                if stdout != expected:
                    raise ValueError(stem + ': output differs from original')
                cycles = pmu_count(counters, 'cycles')
                if cycles == 0 or elapsed <= 0:
                    raise ValueError(stem + ': missing positive timing')
                pair[mode] = {'wall_ns': elapsed, 'cycles': cycles,
                              'branch_misses': branch_misses(counters)}
            samples.append(pair)
        metrics = {}
        for key in ('wall_ns', 'cycles'):
            ratios = [p['candidate'][key] / p['control'][key] for p in samples]
            metrics[key] = release_metric(ratios, policy['seed'] + index, tail)
        evidence['cases'].append({'arguments': arguments, 'orders': orders,
                                  'samples': samples, 'metrics': metrics})
    if hashes != {name: digest(path) for name, path in binaries.items()}:
        raise ValueError('candidate or control changed during release validation')
    evidence['passed'] = all(m['passed'] for c in evidence['cases'] for m in c['metrics'].values())
    (output / 'release-validation.json').write_text(json.dumps(evidence, indent=2))
    return evidence['passed']


def train(config, output):
    output.mkdir(parents=True, exist_ok=False)
    (output / 'config.json').write_text(json.dumps(config, indent=2))
    commands = []
    state = {'schema': 'cmov-group-training-result-v1', 'status': 'running',
             'limitations': ['Candidate and original loop edge are explicitly selected.',
                             'Replay checks do not prove internal determinism.',
                             'Admission is a heuristic for this training distribution.',
                             'Unseen input distributions can regress.']}
    original = Path(config['original']).resolve()
    tool = Path(config['bolt']).resolve()
    region = config['region']
    function_regex = region.get('function_regex', region['function'])
    original_hash = digest(original)
    tool_hash = digest(tool)
    state.update(original_sha256=original_hash, bolt_sha256=tool_hash)
    env = os.environ.copy()
    env['LC_ALL'] = 'C'
    if config.get('perf_library_path'):
        env['LD_LIBRARY_PATH'] = config['perf_library_path']
    if 'cpu' in config:
        os.sched_setaffinity(0, {config['cpu']})
    control_validated = False

    def save():
        (output / 'results.json').write_text(json.dumps(state, indent=2))

    def run(label, argv, timed=False):
        argv = list(map(str, argv))
        entry = {'label': label, 'argv': argv}
        commands.append(entry)
        try:
            start = time.perf_counter_ns() if timed else 0
            process = subprocess.run(argv, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                                     env=env, timeout=config.get('timeout_seconds', 300))
            elapsed = time.perf_counter_ns() - start if timed else None
            (output / (label + '.stdout')).write_bytes(process.stdout)
            (output / (label + '.stderr')).write_bytes(process.stderr)
            entry.update(exit_code=process.returncode,
                         stdout_sha256=hashlib.sha256(process.stdout).hexdigest())
            process.check_returncode()
            if timed:
                entry['wall_ns'] = elapsed
                return process.stdout, elapsed
            return process.stdout
        except Exception as error:
            entry['error'] = str(error)
            raise
        finally:
            (output / 'commands.json').write_text(json.dumps(commands, indent=2))

    def same(label, argv, expected):
        if run(label, argv) != expected:
            raise ValueError(label + ': output differs from original')

    def publish(source):
        # Never publish the unguarded probe as the selected output.
        if digest(original) != original_hash or digest(tool) != tool_hash:
            raise ValueError('input or tool changed during training')
        shutil.copy2(source, output / 'selected.tmp')
        (output / 'selected.tmp').replace(output / 'selected.bolt')
        state['selected_sha256'] = digest(output / 'selected.bolt')

    save()
    try:
        if config.get('deterministic_self_checking_workload') is not True:
            raise ValueError('configuration must assert a deterministic self-checking workload')
        if not config.get('validation_arguments') or not config.get('training_arguments'):
            raise ValueError('training and independent validation arguments are required')
        policy = release_policy(config)
        state['release_validation_requested'] = policy is not None
        samples = config.get('samples', 3)
        if type(samples) is not int or samples < 3:
            raise ValueError('at least three PMU samples are required')
        args = list(map(str, config['training_arguments']))
        expected = run('original-train-0', [original, *args])
        same('original-train-1', [original, *args], expected)
        current = output / 'current.fdata'
        runtime = Path(config['instrumentation_runtime']).resolve()
        state['instrumentation_runtime_sha256'] = digest(runtime)
        run('instrument', [tool, original, '--instrument',
                           '--runtime-instrumentation-lib=' + str(runtime),
                           '--funcs=' + function_regex,
                           '--instrumentation-file=' + str(current),
                           '--cmov-conversion=false', '-o', output / 'instrumented'])
        counts = []
        for replay in range(2):
            same(f'instrumented-{replay}', [output / 'instrumented', *args], expected)
            profile = output / f'exact-{replay}.fdata'
            current.replace(profile)
            counts.append(loop_counts(profile, region))
        if counts[0] != counts[1]:
            raise ValueError('exact loop counts changed between replays')
        state['exact_edges'] = counts[0]
        state['executions'] = sum(counts[0].values())
        common = [tool, original, '--data', output / 'exact-0.fdata', '--lite=0']
        run('control-build', [*common, '--cmov-conversion=false', '-o', output / 'control'])
        same('control-train', [output / 'control', *args], expected)
        validation = []
        for index, argv in enumerate(config['validation_arguments']):
            reference = run(f'original-validation-{index}', [original, *argv])
            same(f'control-validation-{index}', [output / 'control', *argv], reference)
            validation.append((argv, reference))
        control_validated = True
        mode = '--cmov-group-conversion' if config.get('standalone_pass', False) else '--cmov-conversion'
        selectors = [mode, '--cmov-group-function=' + function_regex,
                     '--cmov-group-block=' + str(region['block']),
                     '--cmov-group-first=' + str(region['first']),
                     '--cmov-group-last=' + str(region['last']),
                     '--cmov-group-keep-fallthrough=' + str(region['keep_fallthrough']).lower()]
        # A provisional zero-miss profile checks structural eligibility before
        # executing a candidate. It is NEVER used for the final decision.
        provisional = {'schema': 'cmov-group-miss-bound-v1', 'function_regex': function_regex,
                       **{k: region[k] for k in ('block', 'first', 'last', 'keep_fallthrough')},
                       'deterministic_replay_verified': True,
                       'count_kind': 'exact-original-loop-edges',
                       'original_sha256': original_hash, 'executions': state['executions'],
                       'total_branch_misses': 0}
        probe_profile = output / 'probe-only-not-measured.json'
        probe_profile.write_text(json.dumps(provisional, indent=2))
        log = run('probe-build', [*common, *selectors, '--cmov-group-miss-bound=' + str(probe_profile),
                                  '-o', output / 'probe'])
        transforms = log.count(b'CMOV-GROUP: ')
        if transforms == 0:
            if allocated_sections(output / 'probe') != allocated_sections(output / 'control'):
                raise ValueError('rejected probe differs from control')
            state.update(status='rejected', reason='structural-or-minimum-count-rejection',
                         allocated_sections_equal_control=True)
            publish(output / 'control')
            return state
        if transforms != 1:
            raise ValueError('selector must identify exactly one group')
        same('probe-train', [output / 'probe', *args], expected)
        for index, (argv, reference) in enumerate(validation):
            same(f'probe-validation-{index}', [output / 'probe', *argv], reference)
        misses = []
        for index in range(samples):
            counters = output / f'sample-{index}.csv'
            same(f'probe-pmu-{index}', [config['perf'], 'stat', '-x', ',', '--no-big-num',
                                      '-e', 'branch-misses:u', '-o', counters, '--',
                                      output / 'probe', *args], expected)
            misses.append(branch_misses(counters))
        measured = dict(provisional, total_branch_misses=max(misses),
                        provenance={'training_arguments': args,
                                    'candidate_sha256': digest(output / 'probe'),
                                    'all_user_misses': True, 'samples': misses,
                                    'replay_checks': 'stdout and exact loop edges, two runs',
                                    'workload_determinism': 'asserted by configuration author'})
        profile = output / 'measured-profile.json'
        profile.write_text(json.dumps(measured, indent=2))
        log = run('guarded-build', [*common, *selectors, '--cmov-group-miss-bound=' + str(profile),
                                    '-o', output / 'guarded'])
        accepted = log.count(b'CMOV-GROUP: ') == 1
        budget = state['executions'] >= 1000 and 16 * max(misses) < state['executions']
        if accepted != budget:
            raise ValueError('BOLT admission disagrees with measured budget')
        reference = output / ('probe' if accepted else 'control')
        if allocated_sections(output / 'guarded') != allocated_sections(reference):
            raise ValueError('guarded output sections differ from expected version')
        same('guarded-train', [output / 'guarded', *args], expected)
        for index, (argv, reference_output) in enumerate(validation):
            same(f'guarded-validation-{index}', [output / 'guarded', *argv], reference_output)
        state.update(status='accepted' if accepted else 'rejected',
                     reason='measured-budget' if accepted else 'miss-budget',
                     all_user_misses=misses, max_misses_per_execution=max(misses) / state['executions'],
                     validation_cases=len(validation), allocated_sections_equal_reference=True)
        if accepted and policy is not None:
            passed = validate_release(policy, output, run, original, output / 'control',
                                      output / 'guarded', config['perf'])
            state.update(release_validation_passed=passed, bolt_admitted=True)
            if not passed:
                state.update(status='rejected', reason='release-performance-not-established',
                             allocated_sections_equal_control=True)
                publish(output / 'control')
                return state
            state['reason'] = 'measured-budget-and-release-validation'
        publish(output / 'guarded')
        return state
    except Exception as error:
        state.update(status='failed-closed', reason=str(error))
        if control_validated:
            publish(output / 'control')
            state['allocated_sections_equal_control'] = True
        raise
    finally:
        save()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--config', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    result = train(json.loads(args.config.read_text()), args.output.resolve())
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
