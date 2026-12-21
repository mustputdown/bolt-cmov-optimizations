# V1 · Docker 离线复现

| 文件 | 说明 |
|---|---|
| `Dockerfile` | 基于固定摘要 Ubuntu 26.04 的镜像构建文件（构建上下文为项目根） |
| `.dockerignore` | 镜像构建忽略规则 |
| `bolt-cmov-study-image.tar` | 已导出并验证过的离线镜像归档 |
| `delivery-manifest.json` | 镜像标签、ID、归档哈希与运行时指纹 |

从 [Release v1.0.0](https://github.com/mustputdown/bolt-cmov-optimizations/releases/tag/v1.0.0) 下载 `bolt-cmov-study-image.tar`，放入项目的 `docker/` 目录。

## 加载并验证提交镜像

```sh
docker load -i docker/bolt-cmov-study-image.tar
mkdir -p /tmp/v1-results
docker run --rm --network none \
  --mount type=bind,src=/tmp/v1-results,dst=/results \
  bolt-cmov-study:2026-11-18 --suite all --rounds 0 --output /results/verify
```

容器内 `/opt/cmov` 包含 `bin/`（llvm-bolt）、`workloads/`、`profiles/`、`scripts/`、
`patches/` 和 `docs/`。默认入口为 `/opt/cmov/scripts/benchmark.py`。
以上命令从项目根目录执行，输出目录 `/tmp/v1-results/verify` 须为空。默认入口校验输出和代码结构。镜像重放使用已有 profile，PMU/LBR 采样在 Linux／WSL 主机上完成。逐轮性能实验和本地重建步骤见[项目说明](../README.md)。
