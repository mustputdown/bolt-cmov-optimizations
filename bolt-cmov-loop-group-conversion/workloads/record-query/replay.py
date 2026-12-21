"""Offline functional replay of archived BOLT transformation and full query output."""
import argparse,importlib.util,json,subprocess,tempfile
from pathlib import Path
parser=argparse.ArgumentParser();parser.add_argument('--root',type=Path,default=Path('/opt/record-query'))
root=parser.parse_args().root
spec=importlib.util.spec_from_file_location('training',root/'scripts/train-cmov-group.py')
t=importlib.util.module_from_spec(spec);spec.loader.exec_module(t)
meta=json.loads((root/'metadata.json').read_text())
for name,sha in meta['files'].items(): assert t.digest(root/name)==sha,name
work=Path(tempfile.mkdtemp(prefix='record-query-replay-'))
region=meta['region']
command=['llvm-bolt',str(root/'bin/original'),'--data',str(root/'exact.fdata'),'--lite=0',
 '--cmov-group-conversion','--cmov-group-function='+region['function_regex'],
 '--cmov-group-block='+str(region['block']),'--cmov-group-first='+str(region['first']),
 '--cmov-group-last='+str(region['last']),'--cmov-group-keep-fallthrough=true',
 '--cmov-group-miss-bound='+str(root/'measured-profile.json'),'-o',str(work/'rebuilt')]
p=subprocess.run(command,capture_output=True,check=True)
assert p.stdout.count(b'CMOV-GROUP: ')==1
assert t.allocated_sections(work/'rebuilt')==t.allocated_sections(root/'bin/candidate')
checks=[]
for name in meta['cases']:
 case=meta['datasets'][name]
 argv=case['arguments'][:]
 argv[1]=str(root/'data'/Path(argv[1]).name);argv[2]=str(root/'data'/Path(argv[2]).name);argv[3]=str(work/'answers.bin')
 expected=None
 for variant in ['original','control','legacy','candidate','rebuilt']:
  binary=work/'rebuilt' if variant=='rebuilt' else root/'bin'/variant
  p=subprocess.run([str(binary),*argv],capture_output=True,check=True)
  if expected is None:expected=p.stdout
  assert p.stdout==expected
  assert t.digest(work/'answers.bin')==case['answer_sha256']
  checks.append({'case':name,'variant':variant,'answer_sha256':case['answer_sha256']})
result={'transform_rebuilt':True,'allocated_sections_equal':True,'checks':checks,'pmu_training_performed':False}
(work/'results.json').write_text(json.dumps(result,indent=2))
print(json.dumps(result,indent=2))
print('PASS: record-query offline replay')