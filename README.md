# LLVM BOLT CMOV 优化

本项目包含两个独立的课程设计版本，均以 LLVM 提交 `3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6` 为构建基线。

| 版本 | 优化 | 入口 |
|---|---|---|
| V1 | 利用寄存器依赖深度和 profile 过滤分支与 MOV 到 CMOV 的转换 | [V1](bolt-cmov-dependency-cost-filter/README.md) |
| V2 | 根据循环地址依赖与实测预算，将 CMOV 组转换为分支与 MOV | [V2](bolt-cmov-loop-group-conversion/README.md) |

每个版本提供发布补丁、测试负载、实验摘要与 PDF 设计文档。应用补丁时请使用对应的干净 LLVM 工作树。

公开仓库省略 LLVM 源码副本、报告制作脚本、历史归档、编译产物、原始 perf 二进制数据和离线 Docker 镜像。完整离线镜像与原始采样记录保留在本地交付材料中。Dockerfile 需要相应的构建上下文。
