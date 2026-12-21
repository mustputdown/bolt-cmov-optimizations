# 2026-12-14 主线固定快照审计（已完成）

固定官方 main 为 6a5d11f7b609bc6a91ee7b33c22c45e06dcddc08，提交时间
2026-12-14T11:12:29Z。构建和补丁基线仍为 2026-11-02 的 3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6。

已验证提交、根树与 BOLT 树的引用关系。BOLT 树含 1,386 个文件；相对基线，lib/include/tools
中有 66 个变更路径。补查 CMOV 实现和构建清单后共 68 个目标，全部 68 个源码文件已按
官方文件树中的 Git blob SHA 校验；X86 后端 X86CmovConversion.cpp 也已按官方 contents
API 的 blob SHA 校验（487af253e057012d52e7aea20204ca2ab6a5a138）。此前 12-14 补查中
缺失的 tools/merge-fdata/merge-fdata.cpp 已补齐。

审阅结论：BOLT 主线 CMOVConversion.cpp 仍将 jcc/MOV 转为 CMOV（fold jcc+mov into cmov）；
已核查的相关实现中没有本项目的后链接成组反向改写及绑定原 ELF 实测预算的准入机制。
LLVM X86 后端的 X86CmovConversion.cpp 已经实现 CMOV 组转分支并带保守代价分析，
因此不能把反向成组转换本身表述为本项目首创；本项目定位是 BOLT 已链接代码上的
循环携带加载地址依赖识别与实测误预测预算准入。该结论限定在本固定提交的已审阅源码范围，
不覆盖所有未合并提案或未来主线变化。

results.json 保存官方提交、树、已核实源码路径、后端 blob 和关键词命中；各源码文件
按官方文件名保存。下载重试造成的部分响应问题已修复为文件下载后校验，先前失败日志保留。