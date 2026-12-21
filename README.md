# LLVM BOLT CMOV 优化课程设计

**V1 和 V2 都是独立提交版本。** 每个项目各有一份发布补丁、一个主 Docker 镜像、一份五章设计报告，以及各自的正确性和性能证据。

## 1. 两个提交版本

| 版本 | 优化内容 | 代表性实验 | 提交入口 |
|---|---|---|---|
| **V1 · CMOV 依赖代价过滤** | 在已有的 **分支与 MOV → CMOV** 转换前，结合寄存器依赖深度和 LBR profile 过滤代价过高的候选。 | 长串联探针相对修复后的旧策略耗时减少 9.20% 和 11.73%。独立目标探针保留原转换收益。 | [项目说明](bolt-cmov-dependency-cost-filter/README.md) · [提交清单](bolt-cmov-dependency-cost-filter/docs/SUBMISSION.md) · [设计报告](bolt-cmov-dependency-cost-filter/docs/设计文档.pdf) |
| **V2 · 循环 CMOV 成组转换** | 识别由 CMOV 结果传递至下一轮加载地址的循环，按实测误预测预算执行 **CMOV 组 → 条件分支与 MOV**。 | 自建查询程序在单键、热点和有序输入上提速。打乱查询顺序后出现回退，离线发布检查据此选择关闭版。 | [项目说明](bolt-cmov-loop-group-conversion/README.md) · [提交清单](bolt-cmov-loop-group-conversion/docs/SUBMISSION.md) · [设计报告](bolt-cmov-loop-group-conversion/docs/设计文档.pdf) |

## 2. 阅读与复现

1. 进入对应项目的提交清单，获取补丁、镜像和设计报告。
2. 阅读报告的实验章，再通过证据索引定位公开摘要和完整本地记录。
3. 从 [Release v1.0.0](https://github.com/mustputdown/bolt-cmov-optimizations/releases/tag/v1.0.0) 下载镜像，按各项目的 Docker 说明离线复验功能。依赖硬件计数器的性能实验使用记录中的 Linux／WSL 环境。

两份发布补丁均以 LLVM 提交 `3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6` 为固定构建基线。应用任一发布补丁时，从固定提交准备干净工作树。两项目的补丁、镜像及实验证据分别对应。
