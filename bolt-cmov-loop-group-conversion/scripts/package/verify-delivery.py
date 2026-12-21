#!/usr/bin/env python3
"""Verify every delivered artifact against root SHA256SUMS.json (Python stdlib)."""
from pathlib import Path
import hashlib
import json
import sys


def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()


def main():
    directory = Path(__file__).resolve().parents[2]
    manifest_path = directory / 'SHA256SUMS.json'
    if not manifest_path.is_file():
        print('MISSING: SHA256SUMS.json', file=sys.stderr)
        return 1
    manifest = json.loads(manifest_path.read_text(encoding='utf-8'))
    if manifest.get('algorithm') != 'sha256' or not isinstance(manifest.get('files'), dict):
        print('INVALID MANIFEST', file=sys.stderr)
        return 1
    errors = []
    for name, expected in manifest['files'].items():
        path = (directory / name).resolve()
        if not path.is_relative_to(directory) or not path.is_file():
            errors.append(f'MISSING/INVALID: {name}')
        elif digest(path) != expected:
            errors.append(f'HASH MISMATCH: {name}')
    for error in errors:
        print(error, file=sys.stderr)
    print(f"Verified {len(manifest['files'])} files; failures={len(errors)}")
    return bool(errors)


if __name__ == '__main__':
    sys.exit(main())
