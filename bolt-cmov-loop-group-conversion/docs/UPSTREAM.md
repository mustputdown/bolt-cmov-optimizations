# 主线对照与补丁基线

| 检查 | 结果 |
|---|---|
| 构建和实测基线 | `3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6`（2026-11-02）。发布补丁通过该提交的 Git 索引应用检查。 |
| 2026-12-21 查询 LLVM 官方 main | `b8c79beedf320602599cf6d2ae1b15a4a561cf8a`（提交于 2026-12-20 17:17:41 UTC）。核对 BOLT 目录树的 1,390 个文件，复算相对基线新增或变更的 66 个源码 blob，并检查 CMOV Pass、构建清单与注册。 |
| 最新快照补丁应用 | 从该提交取得补丁涉及的五个已有文件，在独立目录通过 `git apply --check`。 |
| 最新快照实测 | 当前构建、回归和性能数据对应固定基线。最新版构建、回归和 PMU 数据待补。 |

现有 BOLT Pass 将符合条件的分支和赋值折叠为 CMOV。LLVM 的 X86 编译后端已有成组 CMOV→分支转换。本项目的新增点是 **BOLT 对已链接二进制执行成组反向改写**，识别循环携带的加载地址依赖，并以绑定到 ELF 和候选区域的实测预算准入。核查上述主线快照的 BOLT 目录及注册入口，未发现该 Pass 或选项。

[最新核查快照](https://github.com/llvm/llvm-project/commit/b8c79beedf320602599cf6d2ae1b15a4a561cf8a) · [BOLT CMOV 实现](https://github.com/llvm/llvm-project/blob/b8c79beedf320602599cf6d2ae1b15a4a561cf8a/bolt/lib/Passes/CMOVConversion.cpp) · [Pass 注册](https://github.com/llvm/llvm-project/blob/b8c79beedf320602599cf6d2ae1b15a4a561cf8a/bolt/lib/Rewrite/BinaryPassManager.cpp) · [X86 后端实现](https://github.com/llvm/llvm-project/blob/b8c79beedf320602599cf6d2ae1b15a4a561cf8a/llvm/lib/Target/X86/X86CmovConversion.cpp)

此前的固定快照对照见 [上游审计证据](../evidence/upstream-audit/README.md)。
