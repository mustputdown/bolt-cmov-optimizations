# record-query 文件索引应用

这是为本研究编写的完整应用负载，数据由固定种子生成；不代表第三方生产软件或真实业务数据。
程序支持 CSV 导入、索引持久化、批量精确键查询和结果文件输出。查询实现调用标准
std::lower_bound，没有汇编、noinline、禁用 if-conversion 或其他强制机器码策略。

构建使用 C++17 和正常 -O3，另保留 BOLT 所需的链接重定位。

    clang++ -O3 -g -std=c++17 -fno-pie -no-pie -Wl,--emit-relocs record-query.cc -o record-query
    ./record-query build records.csv index.bin
    ./record-query query index.bin queries.bin answers.bin -

CSV 为无表头的 key,value 十进制无符号 64 位整数，键必须唯一；导入会排序。
二进制查询为小端 uint64 键数组，答案逐项包含两个小端 uint64：found（0/1）和 value。
键不存在时 value 为 0。索引含 magic、记录数、排序键数组、对应值数组。
最后一个参数可替换为预先计算的十进制校验和；不匹配时查询失败。
当前文件格式面向 x86-64，同一实验中串行调用。输出路径必须与输入不同。

实验测量整个 query 进程，包括索引加载和合法性检查、查询文件读取、查找、
校验和计算、结果写入和关闭；采用热页缓存，不执行 fsync，不能作为持久化磁盘吞吐结论。
CSV 导入属于一次性准备阶段，单独保存结果，未纳入查询加速百分比。
Python 字典独立计算每条查询结果，并用整个答案文件的 SHA-256 校验各版本。

复现入口：scripts/prepare-record-query.py、discover-and-train-cmov.py 和 measure-record-query.py。
具体输入、构建命令、CPU、原始 PMU 与测量顺序记录在对应实验包。