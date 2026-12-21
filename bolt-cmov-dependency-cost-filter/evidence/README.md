# V1 · 实验证据索引

| 证据 | 用途 |
|---|---|
| [受控实验协议](controlled-protocol.json) | 两类探针、两批采样及独立评估参数 |
| [随机差分结果](cost-fuzz/results.json) | 128 个随机函数的正确性核查 |
| [采样与构建来源](../provenance.json) | 输入二进制、采样命令和文件指纹 |
| [统计汇总](../results/RESULTS.md) | 三版本耗时、配对区间和装载节比较 |
| [原始实验归档](../archive/README.md) | 逐轮数据、转换诊断与容器复验日志 |

`raw-perf/` 保存采样证据，`*.fdata.log` 记录聚合输出。SQLite、TableGen 的审计材料分别位于 `sqlite-audit/` 和 `tblgen-reloc-audit/`。上游核查见 `upstream-audit.json`。
