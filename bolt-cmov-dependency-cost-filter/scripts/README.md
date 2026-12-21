# V1 · 实验脚本

| 脚本 | 用途 |
|---|---|
| `benchmark.py` | 转换、输出校验、装载节比较与随机交错计时 |
| `check_random.py` | 随机负载与独立 C 参考结果差分 |
| `summarize.py` | 汇总原始结果和探索性配对重采样区间 |

运行前准备应用补丁的 llvm-bolt、匹配的负载和 profile。完整本地交付包另含 `verify_delivery.py`。镜像内的复现命令见 [Docker 说明](../docker/README.md)。
