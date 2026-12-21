# discovery offset 兼容性修复（2026-12-19）

## 现象与原因

`--cmov-group-discover` 在新主线构建上对归档的真实 `search_index` ELF 报告零候选，
而冻结基线工具报告同一候选（block 16、first 8、last 9、`loop_branch:57`）。
新主线的指令缩短等处理会丢失分支的原始 offset 注记（运行日志
`25 instructions were shortened`），而 discovery 把该注记当作硬过滤条件。

## 修复

discovery 不再按 offset 注记硬过滤：候选识别仍完全由 CFG 结构决定；
offset 以可选值保存，候选 JSON 新增 `loop_branch_offset_known` 显式标注注记
是否可用（缺失时 `loop_branch` 为 0）。转换与准入逻辑不变。
同步至 `src/`（规范入口）、v2 worktree 与 discovery lit 测试（新增注记字段断言）；
干净补丁重新生成并通过 `git apply --check`：SHA-256 由 `ea25f3c4aa2508c81c401d4af748b8428e9607fd78558752c4f1d8f4dae76546` 变为
`f3cb24499ec34d76f3538ca5176e6e4a54e5eb51b58e91da9f749db245a92d0e`，新旧差异仅为该修复，旧补丁存档于 `archive/results/cmov-discover-offset-20261219/pre-fix/`。

## 验证

| 环境 | 工具 | 结果 |
|---|---|---|
| 新主线构建（修复前） | `/build-v1` 修复前 | 零候选（复现断点） |
| 新主线构建（修复后） | `b062984e…` | 重新报告候选，`loop_branch_offset_known:false`，区域与冻结工具一致 |
| 冻结基线工具 | `9b6a4f80…` | `loop_branch:57`（与 SUBMISSION 记录的工具哈希一致） |
| 新主线修复后门控矩阵 | 同上 | 获准正确改写；预算/ELF 哈希拒绝时全部装载节与关闭版一致；8/8 组输入输出与原程序一致 |
| 基线重建 + lit 套件 | WSL | 重建 SHA-256 `3a3f0ea7…`；780 项套件 530 通过 / 1 预期失败 / 249 不支持，与 12-12 基线一致；discovery 测试新增注记字段断言通过 |

已知诊断伪影：容器内 gcc 构建的 guard 诊断 ELF 在修复前后与冻结工具上均为零候选
（非规范 lit 输入，旧行为相同，非本修复回归）。完整记录、日志与基线侧重建见
[archive/results/cmov-discover-offset-20261219](../../archive/results/cmov-discover-offset-20261219/README.md)。

## 边界

修复只改变 discovery 的报告方式，不改变转换与准入；2026-12-14 镜像包含修复前工具，
作为历史归档保留。2026-12-19 已用修复后基线工具 `3a3f0ea7…` 重建三个镜像并通过断网
重放与导出重载 ID 复核，详见 [Docker 重建摘要](../docker-20261219/README.md) 和
`archive/results/docker-20261219/`。基线构建的注记保留由集成补丁的
`CMOVGroupDiscover` 分支保证，lit 测试断言 `loop_branch_offset_known:true`。
