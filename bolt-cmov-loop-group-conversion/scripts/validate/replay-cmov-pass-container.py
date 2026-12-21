"""Offline container checks; PMU performance training is intentionally separate."""
from pathlib import Path
import argparse
import importlib.util
import json
import subprocess
import sys

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--output',type=Path,default=Path('/tmp/cmov-pass-replay'))
args=parser.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=False)
scripts=Path(__file__).resolve().parent
tool=Path('/opt/cmov-pass/bin/llvm-bolt')
inputs=Path('/opt/cmov-groups')
training_script=scripts/'train-cmov-group.py'
if not training_script.exists(): training_script=scripts.parent/'train'/'train-cmov-group.py'
spec=importlib.util.spec_from_file_location('training',training_script)
training=importlib.util.module_from_spec(spec);spec.loader.exec_module(training)
commands=[]
def run(label,argv,code=0):
    argv=list(map(str,argv));p=subprocess.run(argv,capture_output=True)
    (out/(label+'.stdout')).write_bytes(p.stdout);(out/(label+'.stderr')).write_bytes(p.stderr)
    commands.append({'label':label,'argv':argv,'exit_code':p.returncode})
    (out/'commands.json').write_text(json.dumps(commands,indent=2))
    assert p.returncode==code,(label,p.returncode,p.stderr.decode())
    return p.stdout+p.stderr
run('group-replay',[sys.executable,scripts/'replay-cmov-groups.py','--root',inputs,
                    '--bolt',tool,'--standalone-pass','--output',out/'groups'])
run('training-parsers',[sys.executable,scripts/'test-training-parsers.py'])
run('admission-gates',[sys.executable,scripts/'test-admission-gates.py','--output',out/'gates'])
result={'tool_sha256':training.digest(tool),'scan':[],'errors':[],
        'group_replay':json.loads((out/'groups/results.json').read_text()),'pmu_training_performed':False,
        'training_parser_tests_passed':True,
        'admission_gates':json.loads((out/'gates/results.json').read_text())}
for compiler in ('clang','gcc'):
    binary=inputs/'search-index'/compiler
    control=out/(compiler+'.control');scanned=out/(compiler+'.scan')
    run(compiler+'-control',[tool,binary,'--lite=0','-o',control])
    log=run(compiler+'-scan',[tool,binary,'--lite=0','--cmov-group-discover','-o',scanned])
    rows=[json.loads(s.split(b': ',1)[1]) for s in log.splitlines() if s.startswith(b'CMOV-GROUP-CANDIDATE: ')]
    assert len(rows)==(1 if compiler=='clang' else 0)
    assert training.allocated_sections(control)==training.allocated_sections(scanned)
    result['scan'].append({'compiler':compiler,'candidates':len(rows),'sections_equal':True})
for i,flags in enumerate([['--cmov-group-discover','--cmov-conversion'],
                         ['--cmov-group-discover','--cmov-group-probe'],
                         ['--cmov-group-conversion'],
                         ['--cmov-group-conversion','--cmov-group-function=search_index',
                          '--cmov-group-block=16','--cmov-group-first=8','--cmov-group-last=9']]):
    target=out/f'error-{i}.bolt'
    log=run(f'error-{i}',[tool,inputs/'search-index/clang','--lite=0',*flags,'-o',target],1)
    assert not target.exists() and b'Stack dump' not in log
    result['errors'].append({'case':i,'exit_code':1,'output_absent':True})
(out/'results.json').write_text(json.dumps(result,indent=2))
print('PASS: standalone pass, group semantics, discovery, admission, mode errors and option gates',flush=True)
