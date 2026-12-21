# scripts

脚本按工作流分组，活动脚本均以项目根（从脚本文件向上两级父目录）定位源码/数据；
历史一次性脚本保存在完整本地包的 `archive/results/`。

## build

- `build/build-cmov-pass.py`：从固定基线和 `src/` 生成/构建独立 Pass；`--prepare-only`
  只验证源码拼装，不修改 LLVM。构建环境使用 WSL 中的固定基线工作区，
  可通过 `--source`、`--build-dir`、`--output` 指定路径。

## train

- `train/train-cmov-group.py`：候选的插桩重放、真实 PMU 误预测采样、准入与可选
  `release_validation` 多输入发布检查。
- `train/discover-and-train-cmov.py`：自动发现候选并对每个候选独立训练，发布一个获准版本。

## measure

- `measure/prepare-record-query.py`：编译 `record-query`、生成独立字典校验的数据与索引。
- `measure/prepare-record-query-confirm.py`：生成同一查询集合的有序/打乱确认数据。
- `measure/measure-record-query.py`：四版本配对端到端计时，逐次校验完整答案 SHA-256。
- `measure/measure-record-query-robustness.py`：四种索引规模、两个逻辑 CPU 的按周期/墙钟对照。

## validate

- `validate/test-training-parsers.py`：训练配置、PMU 计数和发布规则的单元测试。
- `validate/test-admission-gates.py`：选项级门控测试；拒绝不改写、非法选择器失败退出、
  正常获准改写；容器默认入口会调用它。
- `validate/replay-cmov-groups.py`：在归档输入上复放随机语义、压缩输入与 15 组准入判定。
- `validate/replay-cmov-pass-container.py`：容器内默认功能复现入口。
- `validate/check-group-bolt-suite.py`：把 lit 测试注入 LLVM 工作区并运行 BOLT 测试套件。

## audit

- `audit/scan-real-binaries.py`：批量扫描真实第三方程序与系统命令的候选，记录每个二进制哈希。
- `audit/audit-cmov-upstream.py`：固定主线提交并下载核验 BOLT 源码差异。

## package

- `package/package-delivery.py`：扫描项目交付树并生成根目录 `SHA256SUMS.json`，排除点文件、缓存、`docs/tmp/` 和清单自身。
- `package/verify-delivery.py`：按根目录 `SHA256SUMS.json` 复算全部交付文件，缺失或哈希不符时返回非零。

构建辅助脚本需要本地完整包中的 `src/`；打包和校验脚本需要完整交付树。公开版本可通过 [发布补丁](../patch/README.md) 构建。镜像复现见 [Docker 说明](../docker/README.md)。
