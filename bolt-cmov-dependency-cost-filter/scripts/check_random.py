#!/usr/bin/env python3
"""Run 131072 reference-checked calls per variant on randomized MOV sequences."""
from pathlib import Path
import argparse,json,subprocess

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[1])
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();root=args.root.resolve();out=args.output.resolve()
    if out.exists() and any(out.iterdir()):parser.error('Output directory must be empty')
    out.mkdir(parents=True,exist_ok=True);source=root/'workloads/fuzz'
    commands=[]
    def run(label,cmd):
        p=subprocess.run([str(x) for x in cmd],capture_output=True,text=True)
        (out/(label+'.log')).write_text(p.stdout+p.stderr)
        commands.append({'command':[str(x) for x in cmd],'exit_code':p.returncode})
        (out/'commands.json').write_text(json.dumps(commands,indent=2));p.check_returncode();return p.stdout
    run('assemble',['gcc','-c',source/'cases.S','-o',out/'cases.o'])
    run('strip',['strip','--strip-unneeded',out/'cases.o'])
    run('link',['gcc','-O2','-fno-pie','-no-pie','-Wl,--emit-relocs',source/'driver.c',out/'cases.o','-o',out/'input'])
    reference=run('original',[out/'input'])
    results={}
    for name,tool,flags in [('off','llvm-bolt',['--cmov-conversion=false']),
                             ('legacy','llvm-bolt.bias-fixed',['--cmov-conversion']),
                             ('cost','llvm-bolt',['--cmov-conversion','--cmov-conversion-cost-model'])]:
        log=run('bolt-'+name,[root/'bin'/tool,out/'input','--data',source/'profile.fdata','--lite=0','-v=2',*flags,'-o',out/name])
        observed=run('validate-'+name,[out/name]);assert observed==reference
        results[name]={'equal':True,'stdout':observed,'cmov':[x for x in log.splitlines() if 'CMOVConversion total:' in x or 'CMOV cost totals:' in x]}
    # Retained interior symbols can become alternate entries in BOLT. The new
    # filter must preserve these blocks rather than erasing an entry point.
    run('assemble-alternate',['gcc','-c',source/'cases.S','-o',out/'alternate.o'])
    run('link-alternate',['gcc','-O2','-fno-pie','-no-pie','-Wl,--emit-relocs',source/'driver.c',out/'alternate.o','-o',out/'alternate'])
    log=run('bolt-alternate',[root/'bin/llvm-bolt',out/'alternate','--data',source/'profile.fdata','--lite=0','-v=2','--cmov-conversion','--cmov-conversion-cost-model','-o',out/'alternate.cost'])
    observed=run('validate-alternate',[out/'alternate.cost']);assert observed==reference
    results['alternate_entries']={'equal':True,'stdout':observed,'cmov':[x for x in log.splitlines() if 'CMOVConversion total:' in x or 'CMOV cost totals:' in x]}
    (out/'results.json').write_text(json.dumps(results,indent=2));print(json.dumps(results,indent=2))

if __name__=='__main__':main()
