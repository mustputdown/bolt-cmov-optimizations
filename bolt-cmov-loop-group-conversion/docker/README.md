# V2 · Docker 离线复现

主镜像 `bolt-cmov-record-query:2026-12-19` 含 `llvm-bolt`、完整查询负载、输入与重放脚本。提交使用[主镜像归档](../archive/results/docker-20261219/bolt-cmov-record-query-2026-12-19.tar)。下列命令从项目根目录执行。

~~~sh
docker load --input archive/results/docker-20261219/bolt-cmov-record-query-2026-12-19.tar
docker run --pull=never --rm --network=none --cap-drop=ALL --security-opt=no-new-privileges bolt-cmov-record-query:2026-12-19
~~~

默认入口重建变换、比较装载节并校验完整答案。Linux／WSL 上的[训练与测量脚本](../scripts/README.md)负责采集性能计数。

[当期构建和离线复验记录](../evidence/docker-20261219/README.md)收录基础、门控和主镜像哈希与日志。旧配方与脚本见 [归档](../archive/README.md)。
