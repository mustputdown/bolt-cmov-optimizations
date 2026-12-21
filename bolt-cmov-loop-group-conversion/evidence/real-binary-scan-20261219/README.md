# 扩展真实第三方程序扫描（2026-12-19）

使用修复后工具 `3a3f0ea763e1c093ed13ceebebef9394311a53433b4ce30cb35de5542f072248`
和 `--lite=0 --cmov-group-discover --allow-stripped`，对 2026-12-14 初扫 73 个之外的
本机真实 ELF 做扩展扫描（按 SHA-256 去重跳过重叠的 31 个）。

| 批次 | 语料 | 扫描 | ok | error | timeout | 候选 |
|---|---|---:|---:|---:|---:|---|
| 1 | `/usr/bin`、`/usr/sbin`、`/usr/lib/x86_64-linux-gnu`、`/usr/libexec`、Python 扩展 | 1110 | 1090 | 16 | 4 | 9（`/init`） |
| 2 | `local_qlib:latest` 镜像内 <50MB `.so` | 1039 | 1034 | 5 | 0 | 1（`_hnsw.so`） |
| 3 | `/usr/lib/wsl/lib` GPU/驱动库 | 16 | 13 | 1 | 2 | 2（`libdxcore.so`、`libd3d12core.so`） |
| **合计** | | **2165** | **2137** | **22** | **6** | **12 / 4 个二进制** |

累计扫描 **2238 个真实 ELF 二进制**（73 + 2165），发现 **12 个结构候选 / 4 个二进制**：

- `/init`（WSL mini-init，静态 stripped，SHA-256 `06106f90...`）：9 个 FDE 匿名二分查找循环；
- `catboost/hnsw/_hnsw.so`（CatBoost 1.2.10，`local_qlib:latest`）：1 个
  `std::__y1::__next_prime`（libc++ 素数表二分查找）；
- `libdxcore.so`、`libd3d12core.so`（WSL GPU/DirectX 用户态库）：各 1 个同构
  `__next_prime` 循环。

## 可达性与正收益边界

对 `_hnsw.so` 在容器内运行真实 CatBoost HNSW 构建/查询（2000 条 32 维向量、单线程）：
ptrace 断点验证已知热入口 `_build` 命中 1 次，但候选 `__next_prime` 入口、循环头和
循环出口均命中 **0 次**。反汇编显示其调用链位于 `NPrivate::TTestEnv::ReInitialize`
及静态初始化（`_GLOBAL__sub_I_dot_product.cpp` / `FromYaTest`），不属于 HNSW 工作负载。
详见 [archive/results/real-binary-scan-20261219/hnsw-reachability/README.md](../../archive/results/real-binary-scan-20261219/hnsw-reachability/README.md)。

`/init` 不是当前可重复运行的用户负载，`libdxcore/libd3d12core` 也不是独立可运行负载。
因此：**第三方真实二进制中存在结构候选**已由扩展扫描证明；**第三方真实工作负载正收益
仍未证明**。该边界与 2026-12-14 初扫一致，不将结构命中表述为收益。

完整扫描结果、脚本、原始日志、候选明细和 HNSW 可达性补查在
[archive/results/real-binary-scan-20261219](../../archive/results/real-binary-scan-20261219/README.md)。
