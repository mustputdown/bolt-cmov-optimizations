# V1 · CMOV 依赖代价过滤

在 BOLT 将分支与 MOV 转为 CMOV 前，比较物理寄存器依赖深度，并结合 profile 筛选候选。选项 `--cmov-conversion-cost-model` 默认关闭。

长串联探针相对修复后的旧策略耗时减少 **9.20% 和 11.73%**。独立目标探针保留原转换收益；低误预测探针、SQLite 和 TableGen 为未转换对照。真实应用收益仍待验证。

## 交付与实验

- [提交与验收](docs/SUBMISSION.md) · [设计文档 PDF](docs/设计文档.pdf)
- [发布补丁与测试](patches/README.md) · [负载](workloads/README.md) · [profile](profiles/README.md)
- [实验结果](results/RESULTS.md) · [证据索引](evidence/README.md) · [验证记录](docs/VALIDATION.md)
- [脚本](scripts/README.md) · [Docker 离线复现](docker/README.md)

在 LLVM 固定提交 `3bd152ddbb6df45e0e07d6c9e9eb1573dc6` 的干净工作树中应用 `patches/bolt-cmov-cost-model.patch`，随后构建 llvm-bolt。离线镜像从 [Release v1.0.0](https://github.com/mustputdown/bolt-cmov-optimizations/releases/tag/v1.0.0) 下载。
