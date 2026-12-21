# V2 · 循环 CMOV 成组转换

识别 CMOV 结果参与下一轮加载地址计算的循环，使用实测误预测预算决定是否将 CMOV 组转换为条件分支与 MOV。正式选项 `--cmov-group-conversion` 默认关闭。

自建查询程序的单键、热点和有序输入获益；同一集合打乱后出现回退，离线发布检查据此选择关闭版。直接启用 BOLT 选项时，输入分布变化仍可能导致回退。

## 交付与实验

- [提交与验收](docs/SUBMISSION.md) · [设计文档 PDF](docs/设计文档.pdf)
- [发布补丁](patch/README.md) · [定向测试](tests/README.md) · [负载](workloads/README.md)
- [主实验](evidence/record-query/REPORT.md) · [证据索引](evidence/README.md) · [主线对照](docs/UPSTREAM.md)
- [脚本](scripts/README.md) · [Docker 离线复现](docker/README.md)

在 LLVM 固定提交 `3bd152ddbb6df45e0e07d6c9e9eb1573dc6c` 的干净工作树中应用 `patch/bolt-cmov-group-conversion.patch`，随后构建 llvm-bolt。离线镜像从 [Release v1.0.0](https://github.com/mustputdown/bolt-cmov-optimizations/releases/tag/v1.0.0) 下载。
