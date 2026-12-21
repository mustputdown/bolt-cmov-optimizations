"""Independent query multiset confirmation: sorted versus shuffled."""
import argparse,array,hashlib,json,random,struct,subprocess
from pathlib import Path
parser=argparse.ArgumentParser(); parser.add_argument('--root',type=Path,required=True)
root=parser.parse_args().root.resolve()
protocol={'hypothesis':'fixed candidate helps sorted queries and regresses after shuffling the identical multiset', 'seed':202612140300,'queries':2097152,'post_exploration_confirmation':True}
assert not (root/'confirmation-protocol.json').exists()
(root/'confirmation-protocol.json').write_text(json.dumps(protocol,indent=2))
raw=(root/'index-65536.bin').read_bytes(); n=65536
keys=list(struct.unpack_from('<'+str(n)+'Q',raw,16)); vals=struct.unpack_from('<'+str(n)+'Q',raw,16+8*n)
records=dict(zip(keys,vals)); rng=random.Random(protocol['seed'])
queries=sorted(rng.choice(keys) if rng.random()<0.75 else rng.randrange(1<<40) for _ in range(protocol['queries']))
data=json.loads((root/'datasets.json').read_text())
for name in ['confirm-sorted','confirm-shuffled']:
 if name.endswith('shuffled'): rng.shuffle(queries)
 path=root/(name+'.keys'); path.write_bytes(array.array('Q',queries).tobytes())
 checksum=1469598103934665603; hits=0; oracle=hashlib.sha256(); buf=bytearray()
 for key in queries:
  hit=int(key in records); v=records.get(key,0); hits+=hit
  checksum=((checksum^key)*1099511628211)&((1<<64)-1)
  checksum=((checksum^v^hit)*1099511628211)&((1<<64)-1)
  buf.extend(struct.pack('<QQ',hit,v))
  if len(buf)>=65536: oracle.update(buf); buf.clear()
 oracle.update(buf)
 argv=['query',str(root/'index-65536.bin'),str(path),str(root/'answers.bin'),str(checksum)]
 p=subprocess.run([str(root/'record-query'),*argv],capture_output=True,check=True)
 (root/(name+'.stdout')).write_bytes(p.stdout)
 assert hashlib.sha256((root/'answers.bin').read_bytes()).hexdigest()==oracle.hexdigest()
 data[name]={'arguments':argv,'mode':name,'records':n,'queries':len(queries),'seed':protocol['seed'],'hits':hits,'checksum':checksum,'answer_sha256':oracle.hexdigest(),'keys_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'index_sha256':hashlib.sha256(raw).hexdigest()}
 print('Independent oracle verified '+name,flush=True)
a=array.array('Q'); a.frombytes((root/'confirm-sorted.keys').read_bytes())
b=array.array('Q'); b.frombytes((root/'confirm-shuffled.keys').read_bytes())
assert sorted(b)==list(a)
(root/'datasets.json').write_text(json.dumps(data,indent=2))
(root/'confirmation-multiset.json').write_text(json.dumps({'identical_query_multiset':True,'same_hit_count':data['confirm-sorted']['hits']==data['confirm-shuffled']['hits']},indent=2))