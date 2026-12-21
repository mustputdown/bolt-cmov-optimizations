# 提交与任务验收

## 提交件

| 要求 | 当前交付 |
|---|---|
| 一份代码补丁 | [七文件发布补丁](../patch/bolt-cmov-group-conversion.patch)，SHA-256 为 `f3cb24499ec34d76f3538ca5176e6e4a54e5eb51b58e91da9f749db245a92d0e`。 |
| 一个 Docker | [主镜像 tar](https://github.com/mustputdown/bolt-cmov-optimizations/releases/download/v1.0.0/bolt-cmov-record-query-2026-12-19.tar)，含 `llvm-bolt`、负载、输入和脚本。见 [离线复现](../docker/README.md)。 |
| 一份设计文档 | [设计文档](设计文档.pdf)涵盖问题描述、优化设计、实现细节、实验验证和局限性。 |

镜像内 `/opt/cmov-pass/bolt-cmov-pass-complete.patch` 是构建时的完整研究补丁，实算 SHA-256 为 `98beb912f2fca9ffac1cb3bcb46654a7506416ec265863af7354d21c7655703d`。作业提交使用表中的独立七文件发布补丁。

## 评分项和证据

| 要求 | 结论 | 依据 |
|---|---|---|
| 主线对照与创新 | 现行主线源码核查未发现同类 BOLT Pass，发布补丁应用检查通过。正文注明构建与实验所用的固定基线。 | [主线对照](UPSTREAM.md) |
| 完成代码并通过选项控制 | **满足**。独立 Pass，`--cmov-group-conversion` 默认关闭；`--cmov-group-discover` 报告候选。 | [发布补丁](../patch/README.md)、[测试](../tests/README.md) |
| 明确有效与无效负载 | **满足已测范围**。单键、热点和有序输入获益，均匀随机与同集合打乱出现回退。 | [主实验](../evidence/record-query/REPORT.md) |
| 正确性及完整性能数据 | **满足已测范围**。两批各 15 轮、四版本、共 1,080 次计时并校验答案。固定基线 BOLT 回归 530 通过、1 预期失败、249 不支持。此次现场断网重放完成 25 组答案检查，选项门控辅助镜像也通过。 | [主实验](../evidence/record-query/REPORT.md)、[基线回归](../evidence/discovery-offset-fix/README.md)、[镜像复验](../evidence/docker-20261219/README.md) |
| 开启后不满足条件时无回退 | **已测拒绝路径成立，任意部署输入未证明**。被 Pass 拒绝的候选与关闭版装载节一致。离线发布检查发现打乱输入回退时，最终发布文件与关闭版逐字节相同。直接 BOLT 选项只做单次准入，获准二进制换输入后可能回退。 | [选项门控](../evidence/admission-gates/README.md)、[发布拒绝](../evidence/record-query/broad-domain-verification.json) |

自建应用的有效输入墙钟约减少 17%–28%。第三方累计扫描 2,238 个 ELF，在 4 个二进制中发现 12 个结构候选；第三方工作负载正收益尚未证明。跨索引规模与双逻辑 CPU 测量来自同一台机器。见 [实验证据索引](../evidence/README.md)。

报告与交付记录按固定构建基线陈述实测结果。对未列入验证的部署输入，直接 BOLT 选项的性能表现仍受输入分布和平台约束。

按代码模块核对报告内容见 [实现与实验证据覆盖](COVERAGE.md)。
