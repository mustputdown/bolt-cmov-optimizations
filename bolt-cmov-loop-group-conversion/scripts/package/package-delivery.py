#!/usr/bin/env python3
"""Generate the final root SHA256SUMS.json for the delivery tree (stdlib only)."""
from pathlib import Path
import hashlib
import json


def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()


def included(relative):
    if relative.as_posix() == 'SHA256SUMS.json':
        return False
    if any(part.startswith('.') for part in relative.parts):
        return False
    if any(part == '__pycache__' for part in relative.parts):
        return False
    if relative.parts[:2] == ('docs', 'tmp'):
        return False
    if relative.name.startswith('~$') or relative.suffix in {'.pyc', '.pyo'}:
        return False
    return True


def main():
    root = Path(__file__).resolve().parents[2]
    files = {}
    for path in sorted(root.rglob('*')):
        if not path.is_file():
            continue
        relative = path.relative_to(root)
        if included(relative):
            files[relative.as_posix()] = digest(path)
    manifest = {'algorithm': 'sha256', 'files': files}
    out = root / 'SHA256SUMS.json'
    tmp = out.with_suffix('.json.tmp')
    tmp.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
    tmp.replace(out)
    print(f'Wrote {out.name}: {len(files)} files')


if __name__ == '__main__':
    main()
