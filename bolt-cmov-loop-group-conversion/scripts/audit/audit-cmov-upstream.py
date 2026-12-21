"""Pin official LLVM main and review the complete BOLT source delta."""
from pathlib import Path
import argparse
import json
import re
import subprocess

base = Path.home() / 'cmov-study'
baseline = '3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6'
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--repo', type=Path, default=Path(__file__).resolve().parents[3] / 'llvm-project')
parser.add_argument('--output', type=Path, default=base / 'cmov-upstream-20261125')
args = parser.parse_args()
repo = args.repo.resolve()
out = args.output.resolve()
out.mkdir(exist_ok=False)
api = 'https://api.github.com/repos/llvm/llvm-project'
raw = 'https://raw.githubusercontent.com/llvm/llvm-project'


def get(url, name):
    # File output lets curl discard a partial response before retrying.
    download = out / (name + '.download')
    response = subprocess.run(['curl', '-fsSL', '--max-time', '20', '--retry', '1',
                               '--output', str(download), url], capture_output=True)
    (out / (name + '.stderr')).write_bytes(response.stderr)
    response.check_returncode()
    data = download.read_bytes()
    download.replace(out / name)
    return data

ref = json.loads(get(api + '/git/ref/heads/main', 'main-ref.json'))
head = ref['object']['sha']
commit = json.loads(get(api + '/git/commits/' + head, 'head-commit.json'))
top = json.loads(get(api + '/git/trees/' + commit['tree']['sha'], 'head-root-tree.json'))
bolt = next(e['sha'] for e in top['tree'] if e['path'] == 'bolt' and e['type'] == 'tree')
tree = json.loads(get(api + '/git/trees/' + bolt + '?recursive=1', 'head-bolt-tree.json'))
assert not tree['truncated']
lines = subprocess.check_output(['git', '-C', repo, 'ls-tree', '-r', baseline, '--', 'bolt'], text=True)
old = {}
for line in lines.splitlines():
    meta, name = line.split('\t', 1)
    old[name.removeprefix('bolt/')] = meta.split()[2]
new = {e['path']: e['sha'] for e in tree['tree'] if e['type'] == 'blob'}
changed = sorted(name for name in old.keys() | new.keys() if old.get(name) != new.get(name))
source_delta = [name for name in changed if name.startswith(('lib/', 'include/', 'tools/'))]
print(f'{head}: downloading {len(source_delta)} changed source/registration paths', flush=True)
targets = sorted({name for name in source_delta if name in new} |
                 {'lib/Passes/CMOVConversion.cpp', 'lib/Rewrite/BinaryPassManager.cpp', 'lib/Passes/CMakeLists.txt'})
pattern = re.compile(r'cmov|conditional.move|branch.miss', re.IGNORECASE)
matches = {}
verified = []
for path in targets:
    name = 'bolt/' + path
    content = get(f'{raw}/{head}/{name}', ('source_' + name).replace('/', '_'))
    blob = subprocess.check_output(['git', 'hash-object', '--stdin'], input=content, text=False).decode().strip()
    assert blob == new[path], (path, blob, new[path])
    hits = [{'line': i, 'text': text} for i, text in enumerate(content.decode(errors='replace').splitlines(), 1)
            if pattern.search(text)]
    if hits:
        matches[path] = hits
    verified.append(path)
backend = 'llvm/lib/Target/X86/X86CmovConversion.cpp'
get(f'{raw}/{head}/{backend}', 'X86CmovConversion.cpp')
assert head == commit['sha'] and commit['committer']['date'] >= '2026-11-02'
result = {'official_main': head, 'commit_date': commit['committer']['date'], 'baseline': baseline,
          'bolt_tree': bolt, 'tree_file_count': len(new), 'changed_paths': changed,
          'changed_source_paths': source_delta, 'verified_source_paths': verified, 'matches': matches}
(out / 'results.json').write_text(json.dumps(result, indent=2))
print(json.dumps({k: result[k] for k in ('official_main', 'commit_date', 'tree_file_count')}), flush=True)
print(f'{len(source_delta)} changed source/registration paths, {len(verified)} verified files', flush=True)
