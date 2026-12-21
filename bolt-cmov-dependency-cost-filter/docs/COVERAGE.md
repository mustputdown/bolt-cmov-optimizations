# 实现与实验证据覆盖

| 已完成工作 | 报告位置 | 核对材料 |
|---|---|---|
| 物理寄存器双状态深度、别名更新 | 第 2、3 章 | 发布补丁 |
| 执行比例、误预测预算、严格接受判据 | 第 2 章与表 4-4 | 转换日志和判定值表 |
| 比例单位前置修复与净收益归因 | 第 3 章 | 修复后旧策略对照 |
| 默认关闭、显式关闭、拒绝不改写 | 第 3、4 章 | 装载节比较 |
| 额外入口、寄存器宽度与 profile 检查 | 第 2、3 章 | 定向测试和随机差分 |
| 两批长链探针、独立探针、墙钟与 CPU 时间 | 4.3、图 4-1 与表 4-3 | results/effects.json |
| 首批长串联复现参数、三版本计时、配对统计 | 4.1、4.3 | scripts/benchmark.py、scripts/summarize.py、archive/results/cost-controlled-1-probe16-chain-50/ |
| SQLite、TableGen、低误预测负例 | 第 4 章 | docs/VALIDATION.md |
| 527 项回归、128 个随机函数、额外入口保护 | 第 4 章 | docs/VALIDATION.md |
| Docker 8 个负载和计时流程 | 4.2 与第 5 章复现入口 | results/container-validation.json |

报告的正收益限于机制探针。原始逐轮记录保留在 archive，报告内保留基线、关键统计量及证据索引。
