# workloads

| 路径 | 内容 | 用途 |
|---|---|---|
| `probe4/` | 4 条 MOV 的依赖探针 | 小规模独立/串联/重复目标结构 |
| `probe16/` | 16 条 MOV 的依赖探针 | V1 主要收益正例（长串联）与独立探针保留收益 |
| `fuzz/` | 随机移动序列生成与参考实现 | 128 个随机函数差分测试及额外入口测试 |
| `sqlite/` | SQLite 3.54.1 真实程序与输入 | 未触发新策略转换的负例 |
| `tablegen/` | 基线 TableGen 二进制与输入 | 未触发新策略转换的负例 |
| `cases.json` | 基准案例定义 | `scripts/benchmark.py` 的负载清单 |

负载说明和运行参数以 `cases.json` 及根 README 为准；二进制是预构建测试负载，
源码/构建记录在 `evidence/` 与 `provenance.json` 中。