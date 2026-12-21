"""Paired end-to-end measurements of one fixed admitted application across input distributions."""
import argparse, hashlib, importlib.util, json, os, random, statistics, subprocess, time
from pathlib import Path
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--root',type=Path,required=True)
parser.add_argument('--output',type=Path,required=True)
parser.add_argument('--cases',nargs='+'); parser.add_argument('--seed',type=int,default=2026121402)
a=parser.parse_args(); root=a.root.resolve(); out=a.output.resolve(); out.mkdir(exist_ok=False)
spec=importlib.util.spec_from_file_location('training',Path(__file__).resolve().parents[1]/'train'/'train-cmov-group.py')
t=importlib.util.module_from_spec(spec); spec.loader.exec_module(t)
config=json.loads((root/'training-config.json').read_text())
data=json.loads((root/'datasets.json').read_text())
base=root/'training/candidate-000'
variants={'original':root/'record-query','control':base/'control','legacy':out/'legacy','candidate':root/'training/selected.bolt'}
case_names=a.cases or ['single-a','single-b','hot16','hot90','uniform','sorted','small-sorted']
protocol={'cases':case_names,'rounds':15,'replicates':2,'seed':a.seed,'cpu':config['cpu'],
 'primary_comparison':'candidate/control; candidate/original and candidate/legacy are supporting comparisons',
 'primary_endpoints':['wall_ns','cycles'],'family_comparisons':len(case_names)*2*2,
 'method':'paired ratios, median, one-sided percentile bootstrap upper; Bonferroni across primary cases/replicates/endpoints',
 'scope':'warm page cache; full query process including buffered file output, no fsync; wall_ns includes perf launch overhead',
 'output_check':'SHA-256 of entire answer file against independent Python dictionary oracle, outside measured time'}
(out/'protocol.json').write_text(json.dumps(protocol,indent=2))
env=os.environ.copy(); env['LD_LIBRARY_PATH']=config['perf_library_path']
os.sched_setaffinity(0,{config['cpu']})
commands=[]
def run(label,command):
 argv=list(map(str,command)); begin=time.perf_counter_ns()
 p=subprocess.run(argv,capture_output=True,env=env,timeout=180)
 elapsed=time.perf_counter_ns()-begin
 (out/(label+'.stdout')).write_bytes(p.stdout); (out/(label+'.stderr')).write_bytes(p.stderr)
 commands.append({'label':label,'argv':argv,'exit_code':p.returncode,'wall_ns':elapsed})
 (out/'commands.json').write_text(json.dumps(commands,indent=2)); p.check_returncode()
 return p.stdout,elapsed
run('legacy-build',[config['bolt'],variants['original'],'--data',base/'exact-0.fdata','--lite=0','--cmov-conversion','-o',variants['legacy']])
hashes={name:t.digest(path) for name,path in variants.items()}
(out/'binary-hashes.json').write_text(json.dumps(hashes,indent=2))
assert hashes['candidate']==json.loads((root/'training/results.json').read_text())['selected_sha256']
rng=random.Random(protocol['seed']); results=[]
for replicate in range(2):
 order=case_names[:]; rng.shuffle(order)
 for case in order:
  args=data[case]['arguments']; expected=None
  for name,binary in variants.items():
   stdout,_=run(f'r{replicate}-{case}-{name}-warmup',[binary,*args])
   if expected is None: expected=stdout
   assert stdout==expected and t.digest(Path(args[3]))==data[case]['answer_sha256']
  samples=[]
  orders=[]
  names=list(variants)
  for i in range(15):
   seq=names[i%4:]+names[:i%4]; orders.append(seq)
  rng.shuffle(orders)
  for round_index,sequence in enumerate(orders):
   pair={}
   for name in sequence:
    label=f'r{replicate}-{case}-{round_index}-{name}'; counters=out/(label+'.csv')
    stdout,elapsed=run(label,[config['perf'],'stat','-x',',','--no-big-num','-e',
      'cycles:u,instructions:u,branches:u,branch-misses:u','-o',counters,'--',variants[name],*args])
    assert stdout==expected
    assert t.digest(Path(args[3]))==data[case]['answer_sha256']
    pair[name]={'wall_ns':elapsed,**{k:t.pmu_count(counters,k) for k in ['cycles','instructions','branches','branch-misses']}}
   samples.append(pair)
  metrics={}
  tail=0.05/protocol['family_comparisons']
  for reference in ['control','original','legacy']:
   metrics[reference]={}
   for metric in ['wall_ns','cycles']:
    ratios=[s['candidate'][metric]/s[reference][metric] for s in samples]
    metrics[reference][metric]=t.release_metric(ratios,protocol['seed']+replicate,tail)
  row={'replicate':replicate,'case':case,'orders':orders,'samples':samples,'metrics':metrics,
       'median_values':{v:{k:statistics.median(s[v][k] for s in samples) for k in samples[0][v]} for v in variants}}
  results.append(row); (out/'results.json').write_text(json.dumps(results,indent=2))
  ratios=metrics['control']; print(f'r{replicate} {case}: wall {ratios["wall_ns"]["median_candidate_over_control"]:.3f}, cycles {ratios["cycles"]["median_candidate_over_control"]:.3f}',flush=True)
assert all(t.digest(variants[n])==h for n,h in hashes.items())
(out/'COMPLETE.json').write_text(json.dumps({'completed_cases':len(results),'all_answer_hashes_match':True,'binary_hashes_unchanged':True},indent=2))