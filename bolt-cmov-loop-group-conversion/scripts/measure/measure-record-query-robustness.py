"""Scale and logical-CPU robustness check for the fixed record-query candidate."""
import argparse
import array
import hashlib
import importlib.util
import json
import os
import random
import statistics
import struct
import subprocess
import time
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--study-root', type=Path, required=True)
parser.add_argument('--output', type=Path, required=True)
args = parser.parse_args()
study = args.study_root.resolve()
out = args.output.resolve()
out.mkdir(parents=True, exist_ok=False)
project = Path(__file__).resolve().parents[2]
spec = importlib.util.spec_from_file_location('training', project / 'scripts/train/train-cmov-group.py')
t = importlib.util.module_from_spec(spec)
spec.loader.exec_module(t)

variants = {
    'original': study / 'record-query',
    'control': study / 'training/candidate-000/control',
    'legacy': study / 'matrix/legacy',
    'candidate': study / 'training/selected.bolt',
}
perf = Path.home() / 'cmov-study/perf-tools/usr/lib/linux-tools-6.8.0-149/perf'
env = os.environ.copy()
env['LD_LIBRARY_PATH'] = str(Path.home() / 'cmov-study/perf-tools/usr/lib/x86_64-linux-gnu')
for name, path in variants.items():
    assert path.is_file(), (name, path)


def digest(path):
    with Path(path).open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


binary_hashes = {name: digest(path) for name, path in variants.items()}
assert binary_hashes['candidate'] == json.loads((study / 'training/results.json').read_text())['selected_sha256']

protocol = {
    'purpose': 'scale and logical-CPU robustness of one fixed formally admitted candidate',
    'scope': 'self-developed record-query; generated data; warm page cache; no fsync',
    'rounds': 15,
    'seed': 2026121501,
    'queries': 2097152,
    'index_sizes': [256, 4096, 65536, 262144],
    'modes': ['single', 'sorted', 'uniform'],
    'cpus': [3, 0],
    'cases': [],
}
for cpu in (3, 0):
    if cpu == 0:
        cases = [(65536, mode) for mode in ('single', 'sorted', 'uniform')]
    else:
        cases = [(size, mode) for size in (256, 4096, 262144) for mode in ('single', 'sorted', 'uniform')]
    for size, mode in cases:
        protocol['cases'].append({'cpu': cpu, 'size': size, 'mode': mode})
(out / 'protocol.json').write_text(json.dumps(protocol, indent=2))

indexes = {}
for size in protocol['index_sizes']:
    path = out / f'index-{size}.bin'
    if size == 65536:
        existing = study / 'index-65536.bin'
        if existing.is_file():
            path.write_bytes(existing.read_bytes())
    if not path.exists():
        rng = random.Random(20261215000 + size)
        keys = sorted(rng.sample(range(1 << 40), size))
        values = [rng.getrandbits(64) for _ in keys]
        header = struct.pack('<QQ', 0x3158444951455255, size)
        path.write_bytes(header + array.array('Q', keys).tobytes() + array.array('Q', values).tobytes())
    raw = path.read_bytes()
    keys = list(struct.unpack_from('<' + str(size) + 'Q', raw, 16))
    values = list(struct.unpack_from('<' + str(size) + 'Q', raw, 16 + 8 * size))
    indexes[size] = (path, keys, dict(zip(keys, values)))

datasets = {}
for index, case in enumerate(protocol['cases']):
    size, mode, cpu = case['size'], case['mode'], case['cpu']
    path, keys, records = indexes[size]
    rng = random.Random(202612160000 + index * 1009 + size)
    hot = keys[0] if keys else 0
    queries = []
    for _ in range(protocol['queries']):
        if mode == 'single':
            queries.append(hot)
        elif mode == 'sorted':
            queries.append(rng.choice(keys) if rng.random() < 0.75 else rng.randrange(1 << 40))
        else:
            queries.append(rng.choice(keys) if rng.random() < 0.75 else rng.randrange(1 << 40))
    if mode == 'sorted':
        queries.sort()
    query_path = out / f'queries-{size}-{mode}-{cpu}.bin'
    query_path.write_bytes(array.array('Q', queries).tobytes())
    checksum = 1469598103934665603
    hits = 0
    oracle = hashlib.sha256()
    buf = bytearray()
    for key in queries:
        hit = int(key in records)
        value = records.get(key, 0)
        hits += hit
        checksum = ((checksum ^ key) * 1099511628211) & ((1 << 64) - 1)
        checksum = ((checksum ^ value ^ hit) * 1099511628211) & ((1 << 64) - 1)
        buf.extend(struct.pack('<QQ', hit, value))
        if len(buf) >= 65536:
            oracle.update(buf)
            buf.clear()
    oracle.update(buf)
    datasets[(size, mode, cpu)] = {
        'index': str(path), 'queries': str(query_path), 'checksum': checksum,
        'hits': hits, 'answer_sha256': oracle.hexdigest(),
        'keys_sha256': digest(query_path), 'index_sha256': digest(path),
        'mode': mode, 'size': size, 'cpu': cpu,
    }
    (out / 'datasets.json').write_text(json.dumps({
        f'{size}-{mode}-cpu{cpu}': v for (s, m, c), v in datasets.items()}, indent=2))
    print(f'prepared {size}-{mode}-cpu{cpu}', flush=True)


def run_case(case, rng):
    size, mode, cpu = case['size'], case['mode'], case['cpu']
    data = datasets[(size, mode, cpu)]
    args_list = ['query', data['index'], data['queries'], str(out / 'answers.bin'), str(data['checksum'])]
    os.sched_setaffinity(0, {cpu})
    expected = None
    for name, binary in variants.items():
        p = subprocess.run([str(binary), *args_list], capture_output=True, env=env, timeout=180)
        p.check_returncode()
        if expected is None:
            expected = p.stdout
        assert p.stdout == expected
        assert digest(out / 'answers.bin') == data['answer_sha256']
    names = list(variants)
    samples = []
    for round_index in range(protocol['rounds']):
        shift = round_index % len(names)
        sequence = names[shift:] + names[:shift]
        rng.shuffle(sequence)
        pair = {}
        for name in sequence:
            counters = out / f'counter-{size}-{mode}-cpu{cpu}-{round_index}-{name}.csv'
            begin = time.perf_counter_ns()
            p = subprocess.run([str(perf), 'stat', '-x', ',', '--no-big-num',
                                '-e', 'cycles:u,instructions:u,branches:u,branch-misses:u',
                                '-o', str(counters), '--', str(variants[name]), *args_list],
                               capture_output=True, env=env, timeout=180)
            elapsed = time.perf_counter_ns() - begin
            p.check_returncode()
            assert p.stdout == expected
            assert digest(out / 'answers.bin') == data['answer_sha256']
            pair[name] = {'wall_ns': elapsed,
                          **{k: t.pmu_count(counters, k) for k in
                             ['cycles', 'instructions', 'branches', 'branch-misses']}}
        samples.append(pair)
    tail = 0.05 / (len(protocol['cases']) * 2)
    metrics = {}
    for reference in ('control', 'original', 'legacy'):
        metrics[reference] = {}
        for metric in ('wall_ns', 'cycles'):
            ratios = [s['candidate'][metric] / s[reference][metric] for s in samples]
            metrics[reference][metric] = t.release_metric(
                ratios, protocol['seed'] + size + cpu, tail)
    return {
        'cpu': cpu, 'size': size, 'mode': mode, 'samples': samples, 'metrics': metrics,
        'median_values': {v: {m: statistics.median(s[v][m] for s in samples) for m in samples[0][v]}
                          for v in variants},
    }


rng = random.Random(protocol['seed'])
results = []
for case in protocol['cases']:
    row = run_case(case, rng)
    results.append(row)
    (out / 'results.json').write_text(json.dumps(results, indent=2))
    ratio = row['metrics']['control']
    print(f"cpu{case['cpu']} {case['size']}-{case['mode']}: "
          f"wall={ratio['wall_ns']['median_candidate_over_control']:.3f} "
          f"cycles={ratio['cycles']['median_candidate_over_control']:.3f}", flush=True)
assert all(digest(path) == h for name, path in variants.items() for h in [binary_hashes[name]])
(out / 'COMPLETE.json').write_text(json.dumps({
    'completed_cases': len(results), 'all_answers_verified': True,
    'binary_hashes_unchanged': True, 'binary_hashes': binary_hashes}, indent=2))