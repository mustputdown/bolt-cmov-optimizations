"""Scan real third-party programs for structural CMOV-group candidates."""
import argparse
import hashlib
import json
import struct
import subprocess
import time
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--tool', type=Path, required=True)
parser.add_argument('--output', type=Path, required=True)
parser.add_argument('--timeout', type=int, default=120)
args = parser.parse_args()
out = args.output.resolve()
out.mkdir(parents=True, exist_ok=False)
tool = args.tool.resolve()

HOME = Path.home() / 'cmov-study'
system_commands = [
    'bash', 'dash', 'grep', 'sed', 'awk', 'sort', 'uniq', 'find', 'xargs',
    'tar', 'gzip', 'xz', 'bzip2', 'curl', 'git', 'ssh', 'python3', 'perl',
    'make', 'gcc', 'g++', 'ld', 'objdump', 'readelf', 'nm', 'strings', 'diff',
    'cmp', 'bc', 'file', 'sha256sum', 'ls', 'cp', 'mv', 'date', 'env',
]
candidates = []
candidates += sorted((HOME / 'build-baseline/bin').iterdir())
candidates += [
    HOME / 'real-workloads/llvm-tblgen.reloc',
    HOME / 'real-expansion-20261119/compiler/clang-24.lld.reloc',
    HOME / 'real-expansion-20261119/lz4-1.10.0/programs/lz4',
    HOME / 'real-expansion-20261119/zstd-1.5.7/programs/zstd',
    HOME / 'sqlite-workload/sqlite3',
]
for name in system_commands:
    path = Path('/usr/bin') / name
    if path.exists():
        candidates.append(path)

seen = set()
records = []


def sha256(path):
    with path.open('rb') as stream:
        digest = hashlib.sha256()
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            digest.update(block)
        return digest.hexdigest()


def elf_info(path):
    with path.open('rb') as stream:
        header = stream.read(64)
    if len(header) < 64 or header[:4] != b'\x7fELF' or header[4] != 2 or header[5] != 1:
        return {'elf64_le': False, 'x86_64': False, 'has_symtab': False}
    machine = struct.unpack_from('<H', header, 18)[0]
    shoff = struct.unpack_from('<Q', header, 40)[0]
    shentsize, shnum, shstrndx = struct.unpack_from('<HHH', header, 58)
    has_symtab = False
    if shoff and shentsize >= 64 and shnum:
        with path.open('rb') as stream:
            stream.seek(shoff)
            sections = []
            for _ in range(shnum):
                raw = stream.read(shentsize)
                if len(raw) < 64:
                    break
                sections.append(struct.unpack_from('<IIQQQQIIQQ', raw))
            if shstrndx < len(sections):
                string_section = sections[shstrndx]
                stream.seek(string_section[4])
                names = stream.read(string_section[5])
                for section in sections:
                    end = names.find(b'\0', section[0])
                    name = names[section[0]:end]
                    if name == b'.symtab':
                        has_symtab = True
                        break
    return {'elf64_le': True, 'x86_64': machine == 62, 'has_symtab': has_symtab}


for path in candidates:
    if not path.is_file() or not path.stat().st_mode & 0o111:
        continue
    key = str(path.resolve())
    if key in seen:
        continue
    seen.add(key)
    info = elf_info(path)
    record = {'path': str(path), 'bytes': path.stat().st_size, 'sha256': sha256(path), **info,
              'candidates': [], 'candidate_count': 0}
    if not (info['elf64_le'] and info['x86_64']):
        record.update(status='skipped-not-elf64-x86-64')
        records.append(record)
        print(record['path'].split('/')[-1] + ': skipped', flush=True)
        continue
    stripped = not info['has_symtab']
    timeout = 240 if path.stat().st_size > 100 * 1024 * 1024 else args.timeout
    tmp = out / 'scratch.bolt'
    argv = [str(tool), str(path), '--lite=0']
    if stripped:
        argv.append('--allow-stripped')
    argv += ['--cmov-group-discover', '-o', str(tmp)]
    begin = time.monotonic()
    try:
        process = subprocess.run(argv, capture_output=True, timeout=timeout)
        elapsed = time.monotonic() - begin
        stdout = process.stdout.decode(errors='replace')
        stderr = process.stderr.decode(errors='replace')
        rows = []
        for line in stdout.splitlines():
            if line.startswith('CMOV-GROUP-CANDIDATE: '):
                rows.append(json.loads(line.split(': ', 1)[1]))
        record.update(status='ok' if process.returncode == 0 else 'bolt-error',
                      exit_code=process.returncode, elapsed_s=round(elapsed, 3),
                      candidates=rows, candidate_count=len(rows),
                      stderr_tail=stderr[-600:])
    except subprocess.TimeoutExpired:
        record.update(status='timeout', timeout_s=timeout)
    finally:
        if tmp.exists():
            tmp.unlink()
    records.append(record)
    (out / 'results.json').write_text(json.dumps({
        'tool': str(tool), 'tool_sha256': sha256(tool), 'scope': 'local real binaries, structural scan only',
        'timeout_s': args.timeout, 'binaries': records}, indent=2))
    print(f"{path.name}: {record['status']} candidates={record['candidate_count']}", flush=True)

summary = {}
for record in records:
    summary[record['status']] = summary.get(record['status'], 0) + 1
total_candidates = sum(record['candidate_count'] for record in records)
result = {'tool': str(tool), 'tool_sha256': sha256(tool),
          'scope': 'local real binaries: LLVM tools, built third-party apps and system commands',
          'timeout_s': args.timeout, 'count': len(records), 'status': summary,
          'total_candidates': total_candidates, 'binaries': records}
(out / 'results.json').write_text(json.dumps(result, indent=2))
print(json.dumps({'count': len(records), 'status': summary, 'total_candidates': total_candidates}, indent=2), flush=True)