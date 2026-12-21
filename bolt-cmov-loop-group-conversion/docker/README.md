# V2 · Docker 离线复现

主镜像 `bolt-cmov-record-query:2026-12-19` 含 llvm-bolt、查询负载、输入与重放脚本。镜像从 [Release v1.0.0](https://github.com/mustputdown/bolt-cmov-optimizations/releases/tag/v1.0.0) 下载。以下命令使用下载目录中的文件。

~~~sh
docker load --input bolt-cmov-record-query-2026-12-19.tar
docker run --pull=never --rm --network=none --cap-drop=ALL --security-opt=no-new-privileges bolt-cmov-record-query:2026-12-19
~~~

另两个镜像 `bolt-cmov-pass-2026-12-19.tar` 和 `bolt-cmov-pass-gates-2026-12-19.tar` 分别验证独立 Pass 与选项门控。三个镜像的哈希与重放结果见 [镜像验证记录](../evidence/docker-20261219/README.md)。训练与性能计数采集在 Linux／WSL 主机上进行，见[脚本说明](../scripts/README.md)。
