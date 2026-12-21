# V2 · LLVM BOLT 循环 CMOV 成组转换

V2 是两个独立提交版本之一。它为 X86-64 链接后优化增加一个 Pass，识别结果参与下一轮加载地址计算的 CMOV 组。通过与原 ELF 和候选区域绑定的实测预算后，将 CMOV 组转为条件分支和 MOV。正式选项 `--cmov-group-conversion` 默认关闭。

## 交付与实验

- [提交与验收](docs/SUBMISSION.md)列出补丁、主镜像和验收依据。
- [设计报告](docs/设计文档.pdf)说明候选发现、训练准入、改写与离线发布。
- [主实验](evidence/record-query/REPORT.md)记录自建查询程序的四版本对照。单键、热点和有序输入的耗时减少约 17%–28%。打乱同一查询集合后出现回退，离线发布检查因此选择关闭版。

## 目录导航

| 目录 | 职责 |
|---|---|
| `src/`（本地完整包） | 独立 Pass 源码与集成改动；公开实现见发布补丁 |
| [patch](patch/README.md) | 单份发布补丁 |
| [tests](tests/README.md) | lit 测试与 profile 生成 |
| [workloads](workloads/README.md) | 完整应用与机制探针 |
| [scripts](scripts/README.md) | 构建、训练、测量、验证、审计和打包 |
| [docker](docker/README.md) | 现行镜像配方与离线复现 |
| [docs](docs/README.md) | 交付验收、主线对照和设计报告 |
| [evidence](evidence/README.md) | 实验摘要与原始数据定位 |
| `archive/`（本地完整包） | 原始实验、镜像归档与历史材料 |

完整本地交付包可运行 `python3 scripts/package/verify-delivery.py` 复核清单。公开镜像见 [Release v1.0.0](https://github.com/mustputdown/bolt-cmov-optimizations/releases/tag/v1.0.0)。
