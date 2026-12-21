"""Run the configured BOLT suite against the guarded tool, then restore V1."""
from pathlib import Path
import hashlib
import json
import os
import shutil
import subprocess
import time
import sys
import argparse
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--with-group-lit',action='store_true')
parser.add_argument('--with-discovery-lit',action='store_true')
parser.add_argument('--bolt',type=Path)
parser.add_argument('--output',type=Path)
parser.add_argument('--standalone-pass',action='store_true')
args=parser.parse_args()
with_group_lit=args.with_group_lit or args.with_discovery_lit
base=Path.home()/'cmov-study'
out=args.output or base/'cmov-groups-20261123'/('full-suite-with-groups' if with_group_lit else 'full-suite')
out.mkdir(parents=True)
tool=args.bolt or base/'cmov-groups-20261123/tool-v4/llvm-bolt.cmov-groups'
default=base/'build-baseline/bin/llvm-bolt';stable=base/'cost-model/llvm-bolt.cost-model'
env=os.environ.copy();env['PYTHONPATH']=str(base/'build-tools')
env['PATH']=str(base/'build-tools/cmake/data/bin')+':'+str(base/'build-tools/bin')+':'+env['PATH']
start=time.monotonic()
temporary=[]
try:
    if with_group_lit:
        test_dir=base/'llvm-project-3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6/bolt/test/X86'
        files=[('cmov-group-guard.s','cmov-group-guard.s'),
               ('make-cmov-group-profile.py','Inputs/make-cmov-group-profile.py')]
        if args.with_discovery_lit:
            files.append(('cmov-group-discovery.s','cmov-group-discovery.s'))
        if args.standalone_pass:
            files.append(('cmov-group-modes.s','cmov-group-modes.s'))
        for name,relative in files:
            target=test_dir/relative
            assert not target.exists(),target
            contents=(Path(__file__).resolve().parents[2]/'tests'/name).read_text()
            if args.standalone_pass and name=='cmov-group-guard.s':
                contents=contents.replace('--cmov-conversion ', '--cmov-group-conversion ')
            if args.standalone_pass and name=='cmov-group-discovery.s':
                contents=contents.replace('--cmov-conversion ', '')
            target.write_text(contents)
            temporary.append(target)
    shutil.copy2(tool,default)
    with (out/'tests.log').open('w') as log:
        p=subprocess.run([base/'build-baseline/bin/llvm-lit','-sv','-j2',base/'build-baseline/tools/bolt/test'],
                         env=env,stdout=log,stderr=subprocess.STDOUT)
finally:
    shutil.copy2(stable,default)
    for path in temporary:path.unlink()
result={'exit_code':p.returncode,'seconds':time.monotonic()-start,
        'tested_tool_sha256':hashlib.sha256(tool.read_bytes()).hexdigest(),
        'default_restored':default.read_bytes()==stable.read_bytes()}
(out/'results.json').write_text(json.dumps(result,indent=2))
print((out/'tests.log').read_text()[-4500:]);print(json.dumps(result));p.check_returncode()
