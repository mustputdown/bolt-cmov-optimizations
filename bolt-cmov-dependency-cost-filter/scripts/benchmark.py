#!/usr/bin/env python3
"""Reproduce transformations, differential checks, and paired timings offline."""
from pathlib import Path
import argparse
import hashlib
import json
import os
import platform
import random
import resource
import statistics
import struct
import subprocess
import time


def sections(path):
    data=path.read_bytes()
    assert data[:6]==b'\x7fELF\x02\x01'
    h=struct.unpack_from('<16sHHIQQQIHHHHHH',data)
    ss=[struct.unpack_from('<IIQQQQIIQQ',data,h[6]+i*h[11]) for i in range(h[12])]
    ns=ss[h[13]];names=data[ns[4]:ns[4]+ns[5]]
    return {names[s[0]:].split(b'\0',1)[0].decode():
            {'type':s[1],'flags':s[2],'address':s[3],'size':s[5],'alignment':s[8],
             'sha256':None if s[1]==8 else hashlib.sha256(data[s[4]:s[4]+s[5]]).hexdigest()}
            for s in ss if s[2]&2}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[1])
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--suite',choices=('micro','real','all'),default='all')
    parser.add_argument('--rounds',type=int,default=11)
    parser.add_argument('--seed',type=int,default=20261121)
    parser.add_argument('--replicate',action='store_true')
    parser.add_argument('--cpu',type=int,help='Allowed logical CPU; defaults to the lowest')
    parser.add_argument('--case',help='Run only the named case')
    args=parser.parse_args()
    if args.rounds<0:parser.error('--rounds must be nonnegative')
    root=args.root.resolve();out=args.output.resolve()
    if out.exists() and any(out.iterdir()):parser.error('Output must be empty')
    out.mkdir(parents=True,exist_ok=True)
    allowed=os.sched_getaffinity(0)
    cpu=min(allowed) if args.cpu is None else args.cpu
    if cpu not in allowed:parser.error('--cpu is outside allowed affinity')
    os.sched_setaffinity(0,{cpu})
    rng=random.Random(args.seed)
    config=json.loads((root/'workloads/cases.json').read_text())
    manifest={'baseline_commit':'3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6',
              'platform':platform.platform(),'cpuinfo':Path('/proc/cpuinfo').read_text(),
              'affinity':sorted(os.sched_getaffinity(0)),'seed':args.seed,'rounds':args.rounds,
              'replicate_profile':args.replicate,'results':[]}
    manifest['bolt_sha256']={p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in (root/'bin').glob('llvm-bolt*')}
    commands=[]
    def run(label,cmd,stdin=None):
        before=resource.getrusage(resource.RUSAGE_CHILDREN)
        start=time.perf_counter_ns()
        p=subprocess.run([str(x) for x in cmd],input=stdin,capture_output=True)
        elapsed=time.perf_counter_ns()-start
        after=resource.getrusage(resource.RUSAGE_CHILDREN)
        (out/(label+'.log')).write_bytes(p.stdout+p.stderr)
        commands.append({'label':label,'command':[str(x) for x in cmd],'exit_code':p.returncode,'ns':elapsed,
                         'cpu_ns':round(1e9*(after.ru_utime+after.ru_stime-before.ru_utime-before.ru_stime)),
                         'voluntary_switches':after.ru_nvcsw-before.ru_nvcsw,
                         'involuntary_switches':after.ru_nivcsw-before.ru_nivcsw})
        (out/'commands.json').write_text(json.dumps(commands,indent=2))
        p.check_returncode();return p,elapsed
    for case in config:
        if args.suite!='all' and case['suite']!=args.suite:continue
        if args.case and case['name']!=args.case:continue
        name=case['name'];binary=root/case['binary']
        scope=['--funcs='+case['args'][0]] if case['suite']=='micro' else []
        profile=root/case.get('replicate_profile',case['profile']) if args.replicate else root/case['profile']
        stdin=(root/case['stdin']).read_bytes() if 'stdin' in case else None
        generated=out/(name+'.generated')
        def command(path):
            values={'root':str(root),'seed':str(args.seed),'generated':str(generated)}
            return [path]+[a.format(**values) for a in case['args']]
        p,_=run(name+'-reference',command(binary),stdin)
        expected=p.stdout
        expected_file=generated.read_bytes() if case.get('generated') else None
        binaries={};stats={};allocated={}
        variants=[('off','llvm-bolt',['--cmov-conversion=false']),
                  ('legacy','llvm-bolt.bias-fixed',['--cmov-conversion']),
                  ('cost','llvm-bolt',['--cmov-conversion','--cmov-conversion-cost-model']),
                  ('disabled','llvm-bolt',['--cmov-conversion','--cmov-conversion-cost-model=false'])]
        for mode,tool,options in variants:
            target=out/(name+'.'+mode)
            p,_=run(name+'-bolt-'+mode,[root/'bin'/tool,binary,'--data',profile,'--lite=0','-v=2',*scope,*options,'-o',target])
            stats[mode]=[s for s in p.stdout.decode().splitlines() if 'CMOV cost' in s or 'CMOVConversion total:' in s]
            allocated[mode]=sections(target)
            p,_=run(name+'-validate-'+mode,command(target),stdin)
            assert p.stdout==expected,(name,mode,'stdout differs')
            if expected_file is not None:assert generated.read_bytes()==expected_file,(name,mode,'file differs')
            binaries[mode]=target
        # A disabled feature must reproduce the prerequisite-fixed strategy.
        assert allocated['disabled']==allocated['legacy'],(name,'disabled policy changed allocated sections')
        entry={'case':name,'suite':case['suite'],'transform_scope':scope,'profile':str(profile.relative_to(root)),
               'profile_sha256':hashlib.sha256(profile.read_bytes()).hexdigest(),
               'input_sha256':hashlib.sha256(binary.read_bytes()).hexdigest(),
               'output_sha256':hashlib.sha256(expected_file if expected_file is not None else expected).hexdigest(),
               'all_outputs_equal':True,'cmov':stats,'samples_ns':{m:[] for m in ('off','legacy','cost')},
               'samples_cpu_ns':{m:[] for m in ('off','legacy','cost')},'order':[],
               'alloc_equal_cost_off':allocated['cost']==allocated['off'],
               'alloc_equal_cost_legacy':allocated['cost']==allocated['legacy'],
               'alloc_equal_disabled_legacy':True}
        (out/(name+'.sections.json')).write_text(json.dumps(allocated,indent=2))
        # Real no-op cases are validated structurally, not assigned a noisy speedup.
        rounds=0 if case['suite']=='real' and entry['alloc_equal_cost_off'] and entry['alloc_equal_cost_legacy'] else args.rounds
        entry['timed_rounds']=rounds
        for repeat in range(rounds):
            order=['off','legacy','cost'];rng.shuffle(order);entry['order'].append(order)
            for mode in order:
                p,elapsed=run(f'{name}-r{repeat:02}-{mode}',command(binaries[mode]),stdin)
                assert p.stdout==expected,(name,mode,repeat,'stdout differs')
                if expected_file is not None:assert generated.read_bytes()==expected_file
                entry['samples_ns'][mode].append(elapsed)
                entry['samples_cpu_ns'][mode].append(commands[-1]['cpu_ns'])
        entry['median_ns']={m:statistics.median(v) if v else None for m,v in entry['samples_ns'].items()}
        manifest['results'].append(entry)
        (out/'results.json').write_text(json.dumps(manifest,indent=2))
        print(json.dumps({k:entry[k] for k in ('case','median_ns','alloc_equal_cost_off','alloc_equal_cost_legacy')}),flush=True)
    if not manifest['results']:raise SystemExit('No selected cases')


if __name__=='__main__':main()
