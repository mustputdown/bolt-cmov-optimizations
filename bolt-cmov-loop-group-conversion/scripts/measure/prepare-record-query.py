"""Prepare reproducible file-backed index application inputs and independent dictionary oracles."""
import argparse, array, hashlib, json, random, struct, subprocess
from pathlib import Path
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--root',type=Path,required=True)
args=parser.parse_args()
root=args.root.resolve()
project=Path(__file__).resolve().parents[2]
base=Path.home()/'cmov-study'
root.mkdir(exist_ok=True)
assert not (root/'datasets.json').exists(), 'use a fresh experiment directory'
protocol={
 'application':'self-developed immutable record index; generated data, not a third-party production application',
 'primary':'held-out repeated-key query command has lower end-to-end wall time and cycles',
 'boundaries':['independent repeated key','16 hot keys','90% one key plus 10% uniform','uniform','sorted','small sorted index'],
 'timing_scope':'entire query process: index loading/validation, input reads, searches, checksum, buffered result writes and close; warm page cache; no fsync durability',
 'excluded':'one-time CSV import/index construction; data generation; oracle computation',
 'cpu':3,'rounds':15,'seed':2026121401,
 'comparisons':['original','same-profile BOLT control','same-profile original CMOV pass','fixed formally admitted new candidate'],
 'decision':'paired ratios, median, 10000 bootstrap draws; one-sided Bonferroni across declared cases and both wall/cycles; no unseen-input guarantee',
}
(root/'protocol.json').write_text(json.dumps(protocol,indent=2))
commands=[]
def run(label,argv,ok=True):
 argv=list(map(str,argv)); p=subprocess.run(argv,capture_output=True,timeout=180)
 (root/(label+'.stdout')).write_bytes(p.stdout); (root/(label+'.stderr')).write_bytes(p.stderr)
 commands.append({'label':label,'argv':argv,'exit_code':p.returncode})
 (root/'prepare-commands.json').write_text(json.dumps(commands,indent=2))
 if ok: p.check_returncode()
 else: assert p.returncode!=0
 return p.stdout
compiler=base/'build-baseline/bin/clang++'
binary=root/'record-query'
run('compile',[compiler,'-O3','-g','-std=c++17','-fno-pie','-no-pie','-Wl,--emit-relocs',project/'workloads/record-query/record-query.cc','-o',binary])
run('compiler-version',[compiler,'--version'])
run('cpu',['lscpu'])
run('kernel',['uname','-a'])
indexes={}
for n in [0,3,1024,65536]:
 rng=random.Random(2026121400+n)
 keys=sorted(rng.sample(range(1<<40),n))
 records={k:rng.getrandbits(64) for k in keys}
 csv=root/f'records-{n}.csv'
 order=list(records.items()); rng.shuffle(order)
 csv.write_text(''.join(f'{k},{v}\n' for k,v in order))
 idx=root/f'index-{n}.bin'
 run(f'build-{n}',[binary,'build',csv,idx])
 assert idx.read_bytes()==struct.pack('<QQ',0x3158444951455255,n)+array.array('Q',keys).tobytes()+array.array('Q',[records[k] for k in keys]).tobytes()
 indexes[n]=(keys,records,idx)
configs=[('train',65536,'single',1048576,100),('validation',3,'uniform',257,101),('empty',0,'uniform',257,102),
 ('single-a',65536,'single',2097152,200),('single-b',65536,'single',2097152,201),
 ('hot16',65536,'hot16',2097152,202),('hot90',65536,'hot90',2097152,203),
 ('uniform',65536,'uniform',2097152,204),('sorted',65536,'sorted',2097152,205),
 ('small-sorted',1024,'sorted',2097152,206)]
datasets={}
for name,n,mode,count,seed in configs:
 rng=random.Random(202612140000+seed); keys,records,idx=indexes[n]
 hot=rng.sample(keys,min(16,n))
 queries=array.array('Q')
 for i in range(count):
  if mode=='single': key=hot[0]
  elif mode=='hot16': key=rng.choice(hot)
  elif mode=='hot90' and rng.random()<0.9: key=hot[0]
  else: key=rng.choice(keys) if keys and rng.random()<0.75 else rng.randrange(1<<40)
  queries.append(key)
 if mode=='sorted': queries=array.array('Q',sorted(queries))
 path=root/(name+'.keys'); path.write_bytes(queries.tobytes())
 checksum=1469598103934665603; hits=0; oracle=hashlib.sha256(); buf=bytearray()
 for key in queries:
  hit=int(key in records); value=records.get(key,0); hits+=hit
  checksum=((checksum^key)*1099511628211)&((1<<64)-1)
  checksum=((checksum^value^hit)*1099511628211)&((1<<64)-1)
  buf.extend(struct.pack('<QQ',hit,value))
  if len(buf)>=65536: oracle.update(buf); buf.clear()
 oracle.update(buf)
 argv=['query',str(idx),str(path),str(root/'answers.bin'),str(checksum)]
 actual=run('original-'+name,[binary,*argv])
 answer_hash=hashlib.sha256((root/'answers.bin').read_bytes()).hexdigest()
 assert answer_hash==oracle.hexdigest()
 assert actual.decode()==f'queries={count} hits={hits} checksum={checksum}\n'
 datasets[name]={'arguments':argv,'mode':mode,'records':n,'queries':count,'seed':202612140000+seed,'hits':hits,
                 'checksum':checksum,'answer_sha256':answer_hash,'keys_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),
                 'index_sha256':hashlib.sha256(idx.read_bytes()).hexdigest()}
 (root/'datasets.json').write_text(json.dumps(datasets,indent=2))
 print('Prepared and independently verified '+name,flush=True)
(root/'duplicate.csv').write_text('1,2\n1,3\n')
run('reject-duplicates',[binary,'build',root/'duplicate.csv',root/'invalid.idx'],False)
(root/'invalid.keys').write_bytes(b'123')
run('reject-truncated',[binary,'query',indexes[3][2],root/'invalid.keys',root/'invalid.answers','-'],False)
argv=datasets['validation']['arguments'][:]; argv[-1]=str(datasets['validation']['checksum']^1)
run('reject-wrong-checksum',[binary,*argv],False)
config=json.loads((project/'archive/results/cmov-pass-20261124/auto-training/65536-2.json').read_text())
config.update(original=str(binary),bolt=str(base/'cmov-refactor-20261212/tool/llvm-bolt.cmov-pass'),
 training_arguments=datasets['train']['arguments'],validation_arguments=[datasets[x]['arguments'] for x in ['validation','empty']],
 release_validation={'rounds':15,'seed':2026121401,'arguments':[datasets[x]['arguments'] for x in ['single-a','single-b']]})
(root/'training-config.json').write_text(json.dumps(config,indent=2))
manifest={'source_sha256':hashlib.sha256((project/'workloads/record-query/record-query.cc').read_bytes()).hexdigest(),
 'binary_sha256':hashlib.sha256(binary.read_bytes()).hexdigest(),'generator_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
(root/'build-manifest.json').write_text(json.dumps(manifest,indent=2))
print('Preparation complete',flush=True)