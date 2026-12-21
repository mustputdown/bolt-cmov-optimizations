# 2026-12-19 Docker 镜像重建与断网复验

2026-12-19 使用修复 discovery offset 兼容性的基线工具重新构建三个镜像。工具 SHA-256：
`3a3f0ea763e1c093ed13ceebebef9394311a53433b4ce30cb35de5542f072248`；同步后的完整补丁
SHA-256：`98beb912f2fca9ffac1cb3bcb46654a7506416ec265863af7354d21c7655703d`
（`CMOVGroupConversion.cpp` 段与修复后源码逐行一致）。

| 镜像 | Image ID | tar | tar SHA-256 |
|---|---|---|---|
| `bolt-cmov-pass:2026-12-19` | `sha256:5f27b223ae99933a5d4275fab6ee0eb8c17b447f8aca76fcc60dd751196e9b51` | `archive/results/docker-20261219/bolt-cmov-pass-2026-12-19.tar` | `0dbc55808237dd4dce7be3fb87af484c09763e09f8bd2584accf9de966d66a86` |
| `bolt-cmov-pass-gates:2026-12-19` | `sha256:35b2ed8ae48de1aa58df236865a4e67845faa8a417f72ea90c3218a56fd270ca` | `archive/results/docker-20261219/bolt-cmov-pass-gates-2026-12-19.tar` | `2776c7df0af4e9b0c9c5d8adb8449c6596542e73851be0101bd53e1e22abd86b` |
| `bolt-cmov-record-query:2026-12-19` | `sha256:f57a101a5ea67781e70519b384b6edd8c7dde075cc8ad19e4839d972872baeb9` | `archive/results/docker-20261219/bolt-cmov-record-query-2026-12-19.tar` | `9db64d4810a5fd69bb78e389a5d0002caa4578ab46bfa0e858deb79e370fca5b` |

三个镜像均以 `--network=none --cap-drop=ALL --security-opt=no-new-privileges` 断网复放：

- `bolt-cmov-pass:2026-12-19`：`PASS: standalone pass, group semantics, discovery, admission, and mode errors`
- `bolt-cmov-pass-gates:2026-12-19`：`PASS: standalone pass, group semantics, discovery, admission, mode errors and option gates`
- `bolt-cmov-record-query:2026-12-19`：`PASS: record-query offline replay`

三个 tar 导出后重新 `docker load` 的 Image ID 均与上表一致。完整日志与逐文件哈希见
[archive/results/docker-20261219](../../archive/results/docker-20261219/README.md)；
2026-12-12/14 镜像作为历史归档保留，不再作为修复后工具的主交付。
