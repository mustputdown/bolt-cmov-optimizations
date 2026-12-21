# scripts

V1 方向的脚本均以本目录上一级为项目根（`Path(__file__).resolve().parents[1]`）。

| 脚本 | 用途 |
|---|---|
| `benchmark.py` | 转换、逐项输出校验、装载节比较与随机交错计时；容器入口 |
| `check_random.py` | 重建随机 64 位移动负载并与独立 C 参考结果做差分校验 |
| `summarize.py` | 汇总原始结果并计算探索性配对重采样区间 |
| `verify_delivery.py` | 按完整本地包根目录 `SHA256SUMS.json` 校验交付文件 |

常用命令见根目录 `README.md`；脚本运行生成的数据应写入新的临时目录，不覆盖 `results/` 和 `archive/`。