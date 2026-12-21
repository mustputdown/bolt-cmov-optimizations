# V2 · 实验证据索引

精选、直接可读的实验摘要与关键 JSON；完整逐轮样本和原始数据在 `archive/results/`。

| 目录 | 内容 |
|---|---|
| [查询程序](record-query/REPORT.md) | 四版本对照、实验协议、二进制指纹与离线发布检查 |
| [选项门控](admission-gates/README.md) | 选项级门控说明与六类结果摘要 |
| `real-binary-scan/` | 2026-12-14 初扫：73 个真实二进制，70 个成功均零候选 |
| `real-binary-scan-20261219/` | 2026-12-19 扩展扫描：新增 2165 个、累计 2238 个真实 ELF，4 个二进制 / 12 个候选及 `_hnsw.so` 可达性补查 |
| `docker-20261219/` | 2026-12-19 修复后工具重建三个镜像、tar 哈希、断网重放与重载结果 |
| [规模实验](robustness/README.md) | 四尺度、双逻辑 CPU 的 12 组测量说明、协议与汇总 |
| `upstream-audit/` | 2026-12-14 主线固定快照审计说明与结果 |
| `discovery-offset-fix/` | 2026-12-19 discovery offset 兼容性修复：现象、修复与验证摘要 |

[实验归档](../archive/README.md)保留原始日志、输入、镜像 tar 和逐阶段哈希清单。
