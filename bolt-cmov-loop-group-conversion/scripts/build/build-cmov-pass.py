"""Build from src/ and restore the existing LLVM checkout after the build.

--prepare-only verifies the source overlay without modifying LLVM or compiling.
The integration patch applies directly to the fixed baseline; the seven-file result is also captured in patch/bolt-cmov-group-conversion.patch.
"""
import argparse
import difflib
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess

BASELINE = '3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6'
INTEGRATION_FILES = (
    'bolt/lib/Core/BinaryFunction.cpp', 'bolt/lib/Passes/CMakeLists.txt',
    'bolt/lib/Rewrite/BinaryPassManager.cpp', 'bolt/include/bolt/Core/MCPlusBuilder.h',
    'bolt/lib/Target/X86/X86MCPlusBuilder.cpp',
)


def digest(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def prepare(source, output, overlay):
    staged = output / 'source'
    for relative in INTEGRATION_FILES:
        target = staged / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes((source / relative).read_bytes().replace(b'\r\n', b'\n'))
    patch = overlay / 'integration.patch'
    apply = ['git', '-c', 'core.autocrlf=false', 'apply']
    subprocess.run([*apply, '--check', str(patch)], cwd=staged, check=True)
    subprocess.run([*apply, str(patch)], cwd=staged, check=True)
    for path in (overlay / 'bolt').rglob('*'):
        if path.is_file():
            target = staged / path.relative_to(overlay)
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(path, target)
    changes = {}
    patch_parts = []
    for path in sorted(staged.rglob('*')):
        if not path.is_file():
            continue
        relative = path.relative_to(staged).as_posix()
        original = source / relative
        before = original.read_bytes() if original.exists() else None
        after = path.read_bytes()
        changes[original] = (before, after)
        patch_parts.append(f'diff --git a/{relative} b/{relative}\n')
        if before is None:
            patch_parts.append('new file mode 100644\n')
        patch_parts.extend(difflib.unified_diff(
            (before or b'').decode().splitlines(True), after.decode().splitlines(True),
            fromfile=f'a/{relative}' if before is not None else '/dev/null',
            tofile=f'b/{relative}'))
    (output / 'standalone-on-v1.patch').write_text(''.join(patch_parts), encoding='utf-8')
    return changes


def main():
    base = Path.home() / 'cmov-study'
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source', type=Path, default=base / ('llvm-project-' + BASELINE))
    parser.add_argument('--build-dir', type=Path, default=base / 'build-baseline')
    parser.add_argument('--output', type=Path, default=base / 'build-cmov-pass')
    parser.add_argument('--prepare-only', action='store_true')
    args = parser.parse_args()
    source = args.source.resolve()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=False)
    overlay = Path(__file__).resolve().parents[2] / 'src'
    changes = prepare(source, output, overlay)
    result = {'baseline': BASELINE, 'prepare_only': args.prepare_only,
              'source_files': {p.relative_to(source).as_posix(): hashlib.sha256(after).hexdigest()
                               for p, (_, after) in changes.items()}}
    if not args.prepare_only:
        default = args.build_dir.resolve() / 'bin/llvm-bolt'
        backup = output / 'llvm-bolt.before-build'
        shutil.copy2(default, backup)
        env = os.environ.copy()
        env['PYTHONPATH'] = str(base / 'build-tools')
        env['PATH'] = (str(base / 'build-tools/cmake/data/bin') + ':' +
                       str(base / 'build-tools/bin') + ':' + env['PATH'])
        try:
            for path, (_, after) in changes.items():
                path.write_bytes(after)
            with (output / 'build.log').open('w') as log:
                subprocess.run([str(base / 'build-tools/bin/ninja'), '-j2', 'llvm-bolt'],
                               cwd=args.build_dir, env=env, stdout=log,
                               stderr=subprocess.STDOUT, check=True)
            shutil.copy2(default, output / 'llvm-bolt.cmov-pass')
        finally:
            for path, (before, _) in changes.items():
                if before is None:
                    path.unlink(missing_ok=True)
                else:
                    path.write_bytes(before)
            shutil.copy2(backup, default)
        result.update(tool_sha256=digest(output / 'llvm-bolt.cmov-pass'),
                      default_bolt_sha256=digest(default))
        backup.unlink()
    result['source_restored'] = all(
        not p.exists() if before is None else p.read_bytes() == before
        for p, (before, _) in changes.items())
    (output / 'manifest.json').write_text(json.dumps(result, indent=2), encoding='utf-8')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
