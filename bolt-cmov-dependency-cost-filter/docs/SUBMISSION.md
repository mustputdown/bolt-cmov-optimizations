# 提交交付说明

本文件是 V1 方向（LBR 驱动的 BOLT CMOV 依赖代价过滤）的统一评阅入口。建议按
“结论与要求对应 → 主交付物 → 实验口径 → 复现与边界”的顺序阅读。

## 一、优化内容

在 BOLT 现有正向 CMOV 转换（if-then 分支块合并为 MOV→CMOV 序列）之上增加一个默认关闭的
代价过滤选项 `--cmov-conversion-cost-model`。该选项比较转换前后的物理寄存器到达深度，并
结合实测分支执行率与误预测率，判断额外依赖是否值得承担；不满足预算的候选保持原样。

- 固定基线：`3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6`
- 正式选项：`--cmov-conversion-cost-model`（默认关闭）
- 配套参数：`--cmov-conversion-mispredict-penalty`、`--cmov-conversion-min-branch-count`、
  `--cmov-conversion-min-gain`
- 完整 patch 同时包含一个比例单位前置修复；实验将它与新代价模型本身的收益分开报告。

## 二、作业要求对应

| 要求 | 本方向的对应材料 |
|---|---|
| 主线没有的新优化/策略改进 | `patches/bolt-cmov-cost-model.patch`；[设计文档 PDF](设计文档.pdf)；`docs/VALIDATION.md` |
| BOLT 选项控制 | 上述四个选项；默认关闭与显式关闭对照见 `docs/VALIDATION.md` 和 `results/effects.json` |
| 明确有效/无效负载 | 有效：`probe16-chain-50` 长依赖链探针；无效：低误预测探针、SQLite、TableGen |
| 代码实现 | `patches/bolt-cmov-cost-model.patch`；`patches/tests/` 的 lit 测试；预构建工具位于 Release 镜像内 |
| 完备实验数据 | `results/RESULTS.md`、`results/effects.json`、原始数据保留在本地归档 |
| 拒绝路径验证 | 长串联候选被拒绝后，与关闭转换版装载节一致。默认或显式关闭过滤时，与修复后旧策略装载节一致。低误预测探针、SQLite 和 TableGen 的开关对照一致。 |
| Docker（工具/负载/脚本） | [Release 镜像](https://github.com/mustputdown/bolt-cmov-optimizations/releases/download/v1.0.0/bolt-cmov-study-image.tar)、`docker/Dockerfile`、`results/container-validation.json` |
| 设计文档 | [设计文档 PDF](设计文档.pdf) |
| 最终完整性 | `provenance.json` 与 Release 镜像 SHA-256 |

## 三、主交付物与哈希

- 代码 patch：[../patches/bolt-cmov-cost-model.patch](../patches/bolt-cmov-cost-model.patch)
  - SHA-256：`33390e85b47e5604f5056393f22021447cdc253e322c540977d4c003cddab273`
- Docker 镜像：[bolt-cmov-study-image.tar](https://github.com/mustputdown/bolt-cmov-optimizations/releases/download/v1.0.0/bolt-cmov-study-image.tar)
  - 标签：`bolt-cmov-study:2026-11-18`
  - Image ID：`sha256:8b2ee9bde6e026bd2ac4e52ae4dfc9b38372b4f53333a3495c55980336703160`
  - tar SHA-256：`1c78976d9dd856dd212d9828e7fe10d4eb310761ba8a2167a3561526d3954bf3`
- 设计文档：[设计文档 PDF](设计文档.pdf)
- 结果摘要：[../results/RESULTS.md](../results/RESULTS.md)、[../results/effects.json](../results/effects.json)
- 验证记录：[VALIDATION.md](VALIDATION.md)
- 原始逐轮数据与镜像复核日志保留在本地归档；公开摘要见 [证据索引](../evidence/README.md)。

## 四、实验结果口径

- 两轮独立受控实验（CPU3、每版本 21 轮、两份 profile、两个评估种子）中，
  新策略相对**修复后的旧策略**在 `probe16-chain-50` 上耗时减少 **9.20% / 11.73%**，
  探索性 95% 区间分别为 `[0.56%, 17.73%]` 和 `[9.61%, 15.74%]`；子进程 CPU 时间方向一致。
- 同一长链探针中，新策略与 `--cmov-conversion=false` 装载节相同：收益来自阻止旧策略进行
  不适合的长依赖链转换，而不是在该探针上比完全关闭转换更快。
- `probe16-independent-50` 上，新策略与修复后旧策略机器码一致，保留旧转换相对关闭转换
  约 **33.66%–35.41%** 的收益。
- 低误预测探针、SQLite、TableGen 在开关对照下输出和全部装载节一致，作为未转换负例。
- 正确性：527 项通过、1 项预期失败、249 项不适用；128 个随机函数、每个版本 131,072 次
  调用与独立 C 参考一致；额外入口负载被保护逻辑拒绝且输出一致。

## 五、复现、Docker 与边界

```sh
# 完整性校验（项目根目录）
# 完整本地交付包可运行 scripts/verify_delivery.py

# 加载并运行已导出的离线镜像
# 先从 Release 下载镜像并放入 docker/ 目录
docker load -i docker/bolt-cmov-study-image.tar
mkdir -p /tmp/v1-results
docker run --rm --network none \
  --mount type=bind,src="/tmp/v1-results",dst=/results \
  bolt-cmov-study:2026-11-18 --suite all --rounds 11 --seed 20261221 --output /results/run1
```

Docker 验证覆盖离线 fdata 重放、随机差分和计时流程；真实 PMU/LBR 采样在原生 WSL 完成。
收益正例限定为机器码机制探针；SQLite、TableGen 没有提供新策略收益正例。当前实现不保证
任意 CPU、profile 漂移或混合代码布局下绝不回退，详细边界见 `docs/VALIDATION.md` 与
[设计文档 PDF](设计文档.pdf)。

按代码模块核对报告内容见 [实现与实验证据覆盖](COVERAGE.md)。
