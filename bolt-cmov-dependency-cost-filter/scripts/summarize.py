#!/usr/bin/env python3
"""Summarize measured paired runs; never claim an effect for identical code."""
from pathlib import Path
import argparse,json,random,statistics

def effect(a,b):
    return 100*(1-statistics.median(a)/statistics.median(b))

def estimate(a,b):
    if not a:return None
    rng=random.Random(20261119)
    samples=[]
    for _ in range(5000):
        indices=[rng.randrange(len(a)) for _ in a]
        samples.append(effect([a[i] for i in indices],[b[i] for i in indices]))
    samples.sort()
    return {'time_reduction_percent':effect(a,b),'paired_bootstrap_95_percent':[samples[125],samples[4874]]}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('inputs',nargs='+',type=Path)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();args.output.mkdir(parents=True,exist_ok=True)
    records=[]
    lines=['# 新策略的三组对照结果','',
           '正值表示耗时减少。相同装载节的组标为“代码相同”，不将计时噪声算作收益。',
           '区间是 5,000 次配对重采样的探索性 95% 区间；不是跨机器或任意负载保证。','',
           '|实验|负载|新策略/关闭耗时中位数（秒）|相对关闭转换|相对修复后旧策略|CPU 时间相对旧策略|',
           '|---|---|---|---|---|---|']
    for path in args.inputs:
        data=json.loads(path.read_text())
        for item in data['results']:
            samples=item['samples_ns'];a=samples['cost']
            row={'experiment':path.parent.name,'case':item['case'],'all_outputs_equal':item['all_outputs_equal'],
                 'median_seconds':{k:statistics.median(v)/1e9 if v else None for k,v in samples.items()},
                 'cost_vs_off':estimate(a,samples['off']),
                 'cost_vs_legacy':estimate(a,samples['legacy']),
                 'alloc_equal_cost_off':item['alloc_equal_cost_off'],
                 'alloc_equal_cost_legacy':item['alloc_equal_cost_legacy'],
                 'alloc_equal_disabled_legacy':item['alloc_equal_disabled_legacy']}
            cpu=item.get('samples_cpu_ns',{})
            row['cpu_vs_legacy']=estimate(cpu['cost'],cpu['legacy']) if cpu.get('cost') else None
            def display(key,identical):
                if identical:return '代码相同'
                if row[key] is None:return '未计时'
                e=row[key];lo,hi=e['paired_bootstrap_95_percent']
                return f'{e["time_reduction_percent"]:.2f}% [{lo:.2f}, {hi:.2f}]'
            med=row['median_seconds']
            time_text=f'{med["cost"]:.6f} / {med["off"]:.6f}' if a else '未计时'
            lines.append(f'|{row["experiment"]}|{row["case"]}|{time_text}|{display("cost_vs_off",row["alloc_equal_cost_off"])}|{display("cost_vs_legacy",row["alloc_equal_cost_legacy"])}|{display("cpu_vs_legacy",row["alloc_equal_cost_legacy"])}|')
            records.append(row)
    (args.output/'effects.json').write_text(json.dumps(records,indent=2))
    (args.output/'RESULTS.md').write_text('\n'.join(lines)+'\n',encoding='utf-8')
    print('\n'.join(lines))

if __name__=='__main__':main()
