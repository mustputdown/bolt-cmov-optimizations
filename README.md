# LLVM BOLT CMOV 优化课程设计

V1 和 V2 是两个独立提交版本，均提供代码补丁、测试负载、实验记录和 PDF 设计文档。构建基线为 LLVM `3bd152ddbb6df45e0e07d6c9e9eb1573dc6`。

| 版本 | 优化方向 | 代表性结果 | 入口 |
|---|---|---|---|
| V1 | 分支与 MOV 转 CMOV 前，按寄存器依赖深度和 profile 过滤候选 | 长串联探针耗时减少 9.20% 和 11.73% | [V1](bolt-cmov-dependency-cost-filter/README.md) |
| V2 | 根据循环地址依赖和实测预算，将 CMOV 组转换为分支与 MOV | 自建查询程序部分输入提速，打乱输入时出现回退 | [V2](bolt-cmov-loop-group-conversion/README.md) |

## 交付与复现

- [V1 提交清单](bolt-cmov-dependency-cost-filter/docs/SUBMISSION.md) · [V1 设计文档](bolt-cmov-dependency-cost-filter/docs/设计文档.pdf)
- [V2 提交清单](bolt-cmov-loop-group-conversion/docs/SUBMISSION.md) · [V2 设计文档](bolt-cmov-loop-group-conversion/docs/设计文档.pdf)
- [Release v1.0.0](https://github.com/mustputdown/bolt-cmov-optimizations/releases/tag/v1.0.0) 提供 4 个离线 Docker 镜像。下载后按各项目 Docker 说明加载。

应用补丁前，请准备上述固定提交的干净 LLVM 工作树。两个版本的补丁分别应用。

公开仓库省略完整 LLVM/SQLite 源码副本、报告制作脚本、历史归档、编译产物和原始 perf 二进制采样。部分日志中的用户目录和邮箱已脱敏。镜像由 Release 分发，完整原始记录保留在本地材料中。
