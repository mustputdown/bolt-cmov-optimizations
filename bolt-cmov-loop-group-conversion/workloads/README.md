# workloads

本方向使用两个互补负载，均从正常 C++ 代码编译，不含强制生成目标机器码的属性：

| 目录 | 类型 | 用途与结论 |
|---|---|---|
| `record-query/` | 自建完整文件索引查询应用 | CSV 导入、持久化索引、批量精确查询、结果文件输出；在重复键、热点和有序查询上有重复端到端收益，均匀随机和打乱顺序会回退；源码说明见其 `README.md` |
| `search/` | 算法级微基准 `search-index.cc` | 隔离 `std::lower_bound` 的索引查找循环，用于早期机制和输入分布实验；结果归档在 `archive/results/` |

`record-query/replay.py` 是离线容器功能复现入口；性能测量使用
`scripts/measure/` 与 `scripts/train/` 下的脚本并保存完整输出哈希。