"""Option-level admission gates: rejection must equal control, acceptance must rewrite."""
from pathlib import Path
import argparse
import hashlib
import json
import struct
import subprocess

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--tool', type=Path, default=Path('/opt/cmov-pass/bin/llvm-bolt'))
parser.add_argument('--inputs', type=Path, default=Path('/opt/cmov-groups'))
parser.add_argument('--output', type=Path, required=True)
args = parser.parse_args()
out = args.output.resolve()
out.mkdir(parents=True, exist_ok=False)
tool = args.tool.resolve()
inputs = args.inputs.resolve()
binary = inputs / 'search-index' / 'clang'
profile = inputs / 'search-tests' / 'profile.fdata'
control = inputs / 'search-tests' / 'control'
guarded_ref = inputs / 'search-tests' / 'keep'
guard = inputs / 'guard-tests'

commands = []


def allocated_sections(path):
    data = path.read_bytes()
    header = struct.unpack_from('<16sHHIQQQIHHHHHH', data)
    sections = [struct.unpack_from('<IIQQQQIIQQ', data, header[6] + i * header[11])
                for i in range(header[12])]
    strings = sections[header[13]]
    names = data[strings[4]:strings[4] + strings[5]]
    return [(names[s[0]:].split(b'\0', 1)[0].decode(), s[1], s[2], s[3], s[5],
             None if s[1] == 8 else hashlib.sha256(data[s[4]:s[4] + s[5]]).hexdigest())
            for s in sections if s[2] & 2]


def run(label, argv, expected_code=0):
    argv = list(map(str, argv))
    process = subprocess.run(argv, capture_output=True, timeout=180)
    (out / (label + '.stdout')).write_bytes(process.stdout)
    (out / (label + '.stderr')).write_bytes(process.stderr)
    commands.append({'label': label, 'argv': argv, 'exit_code': process.returncode})
    (out / 'commands.json').write_text(json.dumps(commands, indent=2))
    assert process.returncode == expected_code, (
        label, process.returncode, process.stderr.decode(errors='replace'))
    return process.stdout + process.stderr


selectors = [
    '--cmov-group-function=search_index',
    '--cmov-group-block=16',
    '--cmov-group-first=8',
    '--cmov-group-last=9',
    '--cmov-group-keep-fallthrough=true',
]
cases = []


def reject_case(name, options):
    target = out / (name + '.bolt')
    log = run(name, [tool, binary, '--data', profile, '--lite=0',
                     '--cmov-group-conversion', *options, '-o', target])
    assert b'CMOV-GROUP: ' not in log, name
    assert allocated_sections(target) == allocated_sections(control), name
    cases.append({'case': name, 'rewritten': False, 'exit_code': 0,
                  'sections_equal_control': True})


# 1. Missing admission evidence file.
reject_case('missing-evidence', selectors +
            ['--cmov-group-miss-bound=' + str(out / 'does-not-exist.json')])

# 2. Valid JSON whose bound ELF hash does not match the input binary.
reject_case('elf-hash-mismatch', selectors +
            ['--cmov-group-miss-bound=' + str(guard / 'wrong-hash.json')])

# 3. Region selector points at a valid-profile-shaped region that is not a
#    convertible CMOV group (block 0, instructions 0..1).
wrong_profile = json.loads((guard / '65536-2.json').read_text())
wrong_profile.update({'block': 0, 'first': 0, 'last': 1})
wrong_path = out / 'wrong-region.json'
wrong_path.write_text(json.dumps(wrong_profile, indent=2))
reject_case('wrong-region-selector', [
    '--cmov-group-function=search_index',
    '--cmov-group-block=0',
    '--cmov-group-first=0',
    '--cmov-group-last=1',
    '--cmov-group-keep-fallthrough=true',
    '--cmov-group-miss-bound=' + str(wrong_path),
])

# 4. Execution count is large enough, but measured misses exceed the 1/16 budget.
reject_case('miss-budget-exceeded', selectors +
            ['--cmov-group-miss-bound=' + str(guard / 'huge-misses.json')])

# Incomplete selector must fail closed with a non-zero exit and no output.
incomplete_target = out / 'incomplete-selector.bolt'
log = run('incomplete-selector', [tool, binary, '--data', profile, '--lite=0',
                                  '--cmov-group-conversion', '-o', incomplete_target], 1)
assert not incomplete_target.exists() and b'Stack dump' not in log
cases.append({'case': 'incomplete-selector', 'exit_code': 1, 'output_absent': True})

# 5. Normal accepted evidence must rewrite and match the guarded reference.
accepted = out / 'normal-accepted.bolt'
log = run('normal-accepted', [tool, binary, '--data', profile, '--lite=0',
                              '--cmov-group-conversion', *selectors,
                              '--cmov-group-miss-bound=' + str(guard / '65536-2.json'),
                              '-o', accepted])
assert log.count(b'CMOV-GROUP: ') == 1
assert allocated_sections(accepted) == allocated_sections(guarded_ref)
validation = ['65536', '4096', '2', '2', '20261127']
expected = subprocess.check_output([str(binary), *validation])
actual = subprocess.check_output([str(accepted), *validation])
assert actual == expected
cases.append({'case': 'normal-accepted', 'rewritten': True, 'exit_code': 0,
              'sections_equal_guarded_reference': True, 'validation_output_equal': True})

result = {'scope': 'declared admission evidence and region selectors; no unseen-input guarantee',
          'tool_sha256': hashlib.sha256(tool.read_bytes()).hexdigest(),
          'sections': cases}
(out / 'results.json').write_text(json.dumps(result, indent=2))
print('PASS: 4 rejection gates equal control, incomplete selector fails closed, accepted path rewrites',
      flush=True)