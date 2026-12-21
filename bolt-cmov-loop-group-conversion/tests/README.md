# tests

本目录保存当前方向的原生 lit 测试源码与 profile 生成脚本：

| 文件 | 检查内容 |
|---|---|
| `cmov-group-discovery.s` | 扫描模式对循环 CMOV 组候选的识别与输出 |
| `cmov-group-guard.s` | 正式准入/研究探针、拒绝时保持机器码、获准改写 |
| `cmov-group-modes.s` | 模式互斥、参数组合及错误处理 |
| `make-cmov-group-profile.py` | 测试中构造绑定 ELF/区域的准入 profile |

这些测试随固定基线的 `bolt/test/X86` 运行；`scripts/validate/check-group-bolt-suite.py`
会把测试放入 LLVM 工作区并运行 BOLT 测试套件，`scripts/validate/replay-cmov-groups.py`
则在归档输入上复放结构、语义和 15 组准入判定。完整测试结果见
`archive/results/cmov-pass-20261212/README.md`（530 通过、1 预期失败、249 不支持）。