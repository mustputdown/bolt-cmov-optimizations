# V2 · 循环 CMOV 成组转换

识别 CMOV 结果参与下一轮加载地址计算的循环，使用实测误预测预算决定是否将 CMOV 组转换为条件分支与 MOV。正式选项 `--cmov-group-conversion` 默认关闭。

- [发布补丁](patch/README.md)
- [定向测试](tests/README.md) · [工作负载](workloads/README.md)
- [主实验](evidence/record-query/REPORT.md) · [证据索引](evidence/README.md)
- [设计文档 PDF](docs/设计文档.pdf) · [脚本](scripts/README.md)

在干净的 LLVM 基线工作树中应用 `patch/bolt-cmov-group-conversion.patch`，随后构建 llvm-bolt。基线提交为 `3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6`。

公开版本省略 LLVM 源码副本、编译产物、历史归档和离线镜像。部分历史证据路径仅适用于完整本地交付包。部分日志中的用户目录和邮箱已脱敏。
