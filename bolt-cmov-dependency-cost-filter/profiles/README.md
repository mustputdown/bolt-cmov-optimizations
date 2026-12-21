# V1 · 离线分支 profile

本目录的 `.fdata` 来自对应输入二进制和负载的聚合分支记录，供 BOLT 离线重放。两批主要实验使用不同的 profile，第二批由 `benchmark.py --replicate` 选择带 `-replicate` 后缀的文件。

| 内容 | 查阅入口 |
|---|---|
| 负载、profile 和参数的对应 | [cases.json](../workloads/cases.json) |
| 采样及聚合来源、输入指纹 | [provenance.json](../provenance.json) |
| 两批运行参数与详细证据 | [实验证据索引](../evidence/README.md) |

重新采样需要匹配的输入二进制和支持 PMU/LBR 的环境。离线容器直接使用这里的文件。
