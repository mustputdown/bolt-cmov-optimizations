# V1 · CMOV 依赖代价过滤

在 BOLT 将分支与 MOV 转为 CMOV 前，使用物理寄存器依赖深度和 profile 筛选候选。选项 `--cmov-conversion-cost-model` 默认关闭。

- [发布补丁与测试](patches/README.md)
- [实验结果](results/RESULTS.md)与[证据索引](evidence/README.md)
- [设计文档 PDF](docs/设计文档.pdf)
- [负载](workloads/README.md) · [脚本](scripts/README.md)

在干净的 LLVM 基线工作树中应用 `patches/bolt-cmov-cost-model.patch`，随后构建 llvm-bolt。基线提交为 `3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6`。

公开版本省略 LLVM 和 SQLite 源码副本、编译产物、原始 perf 二进制数据及离线镜像。部分日志中的用户目录和邮箱已脱敏。
