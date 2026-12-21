"""Portable, offline correctness replay for the 2026-11-23 group archive."""
from pathlib import Path
import argparse
import hashlib
import json
import struct
import subprocess

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[2])
parser.add_argument('--output',type=Path,required=True)
parser.add_argument('--bolt',type=Path)
parser.add_argument('--standalone-pass',action='store_true')
args=parser.parse_args();root=args.root.resolve();out=args.output.resolve()
if out.exists() and any(out.iterdir()):parser.error('--output must be empty')
out.mkdir(parents=True,exist_ok=True)
tool=(args.bolt or root/'tool-v4/llvm-bolt.cmov-groups').resolve();commands=[]
result={'research_only':True,'tool_sha256':hashlib.sha256(tool.read_bytes()).hexdigest(),'fuzz':[],'compression':[],'guard':[]}


def run(label,argv):
    argv=[str(x) for x in argv];p=subprocess.run(argv,capture_output=True)
    (out/(label+'.log')).write_bytes(p.stdout+p.stderr)
    commands.append({'label':label,'command':argv,'exit_code':p.returncode})
    (out/'commands.json').write_text(json.dumps(commands,indent=2));p.check_returncode();return p.stdout


def sections(path):
    data=path.read_bytes();h=struct.unpack_from('<16sHHIQQQIHHHHHH',data)
    ss=[struct.unpack_from('<IIQQQQIIQQ',data,h[6]+i*h[11]) for i in range(h[12])]
    ns=ss[h[13]];names=data[ns[4]:ns[4]+ns[5]]
    return {names[s[0]:].split(b'\0',1)[0].decode():
        [s[1],s[2],s[3],s[5],s[8],None if s[1]==8 else hashlib.sha256(data[s[4]:s[4]+s[5]]).hexdigest()]
        for s in ss if s[2]&2}


def transform(label,binary,profile,function,block,first,last,keep=True,guard=None):
    target=out/(label+'.bolt')
    options=['--cmov-group-miss-bound='+str(guard)] if guard else []
    mode=('--cmov-group-conversion' if guard else '--cmov-group-probe') if args.standalone_pass else '--cmov-conversion'
    log=run(label+'-transform',[tool,binary,'--data',profile,'--lite=0',mode,
        '--cmov-group-function='+function,'--cmov-group-block='+str(block),'--cmov-group-first='+str(first),
        '--cmov-group-last='+str(last),'--cmov-group-keep-fallthrough='+str(keep).lower(),*options,'-o',target])
    return target,log


for keep in (True,False):
    name='fuzz-'+str(keep)
    target,log=transform(name,root/'tests/fuzz-input',root/'tests/entry.fdata','case[0-9]+',0,5,10,keep)
    assert log.count(b'CMOV-GROUP: ')==16
    assert run(name,[target])==(root/'tests/fuzz-reference.log').read_bytes()
    result['fuzz'].append({'keep_fallthrough':keep,'calls':1048576,'equal':True})
inputs=[root/'inputs'/name for name in ('train.corpus','eval.corpus','empty.input','seven.input','zeros.input','random.input','repeated.input')]
for case in json.loads((root/'tests/results.json').read_text())['cases']:
    name=case['case']
    for keep in (True,False):
        target,log=transform(name+'-'+str(keep),root/'originals'/name,root/'tests'/(name+'.fdata'),
            case['function_regex']+'(/.*)?',case['block'],case['first'],case['last'],keep)
        assert log.count(b'CMOV-GROUP: ')==1
        for i,path in enumerate(inputs):
            assert run(f'{name}-{keep}-{i}',[target,path,9,1])==(root/'tests'/f'{name}-reference-{i}.log').read_bytes()
    result['compression'].append({'case':name,'inputs':7,'layouts':2,'equal':True})
for case in json.loads((root/'guard-tests/results.json').read_text())['cases']:
    name=case['case'];accept=case['accepted']
    target,log=transform('guard-'+name,root/'search-index/clang',root/'search-tests/profile.fdata',
        'search_index',16,8,9,True,root/'guard-tests'/(name+'.json'))
    assert (b'CMOV-GROUP: ' in log)==accept
    assert sections(target)==sections(root/'search-tests'/case['reference'])
    for size,mode in [(1024,0),(1024,1),(65536,1),(65536,2)]:
        argv=[size,4096,2,mode,20261127]
        assert run(f'guard-{name}-{size}-{mode}',[target,*argv])==subprocess.check_output([str(root/'search-index/clang'),*map(str,argv)])
    result['guard'].append({'case':name,'accepted':accept,'allocated_sections_equal_reference':True})
    print(name+' '+('ACCEPT' if accept else 'REJECT')+' PASS',flush=True)
(out/'results.json').write_text(json.dumps(result,indent=2))
print('PASS: group semantics, compression inputs, and 15 admission profiles',flush=True)
