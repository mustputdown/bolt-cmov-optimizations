# V1 · BOLT CMOV 依赖代价过滤

V1 是两个独立提交版本之一。它改进 BOLT 已有的分支与 MOV 转 CMOV 策略，在改写前比较两条路径的物理寄存器依赖深度，并用条件边执行比例和实测误预测预算筛选候选。`--cmov-conversion-cost-model` 默认关闭。

## 交付与实验

- [提交与验收](docs/SUBMISSION.md)列出 patch、Docker 和报告。
- [设计文档](docs/设计文档.pdf)解释五章技术内容，[实现与实验证据覆盖](docs/COVERAGE.md)按模块定位。
- [实验结果](results/RESULTS.md)保留受控统计量，[验证记录](docs/VALIDATION.md)记录回归、负例和边界。
- [脚本入口](scripts/README.md)说明基准、随机差分、汇总和完整性校验。

两批长串联探针相对修复后的旧策略耗时减少 **9.20% 和 11.73%**。独立目标探针保留原转换收益，低误预测探针、SQLite 和 TableGen 提供未转换对照。普通应用的收益仍待验证。

## 目录导航

| 目录 | 内容与用途 |
|---|---|
| [patches/](patches/README.md) | 发布补丁和定向 lit 测试 |
| [workloads/](workloads/README.md) · [profiles/](profiles/README.md) | 输入负载及匹配的离线 profile |
| `bin/`（本地完整包） | 新策略、修复后旧策略和原基线工具；离线工具由 Docker 镜像提供 |
| [scripts/](scripts/README.md) | 基准、随机差分、汇总和交付验证 |
| [docker/](docker/README.md) | Dockerfile、主镜像 tar 和镜像清单 |
| [docs/](docs/README.md) | 报告、提交与实现覆盖 |
| [results/](results/README.md) · [evidence/](evidence/README.md) | 统计摘要、采样来源和正确性证据 |
| `archive/`（本地完整包） | 逐轮计时、转换日志和阶段记录 |

## 使用 Docker

在具备完整构建上下文的项目根目录构建（Linux x86-64）：

```sh
docker build -f docker/Dockerfile -t bolt-cmov-study:2026-11-18 .
```

从 [Release v1.0.0](https://github.com/mustputdown/bolt-cmov-optimizations/releases/tag/v1.0.0) 下载 `bolt-cmov-study-image.tar`，放入 `docker/` 后加载：

```sh
docker load -i docker/bolt-cmov-study-image.tar
```

创建临时输出目录并映射到容器（Linux/WSL shell）：

```sh
mkdir -p /tmp/v1-results
docker run --rm --network none \
  --mount type=bind,src="/tmp/v1-results",dst=/results \
  bolt-cmov-study:2026-11-18 \
  --suite all --rounds 11 --seed 20261121 --output /results/run1
```

PowerShell 使用绝对路径替换 `src`；输出子目录必须为空。测试脚本选择容器允许的最小 CPU
并设置亲和性；不要在计时期间并行运行编译或压测。`--cpu N` 可指定允许的逻辑 CPU。
脚本记录墙钟时间、子进程 CPU 时间和上下文切换。微基准通过 `--funcs` 只优化被测函数；
真实 SQLite 与 TableGen 按整程序处理。

第二份 profile 复测：

```sh
docker run --rm --network none \
  --mount type=bind,src="/tmp/v1-results",dst=/results \
  bolt-cmov-study:2026-11-18 \
  --suite micro --rounds 11 --replicate --seed 20261123 --output /results/run2
```

只验证正确性和结构、不计时使用 `--suite all --rounds 0`。随机差分测试：

```sh
docker run --rm --network none \
  --entrypoint python3 bolt-cmov-study:2026-11-18 \
  /opt/cmov/scripts/check_random.py --output /tmp/fuzz-check
```

## 原生 Linux/WSL 运行

需要兼容的 glibc/libstdc++、zlib、Python 3；随机负载重建还需要 GCC 与 binutils。
预构建程序来自 Ubuntu 26.04，较旧系统优先使用容器。

```sh
python3 scripts/benchmark.py --suite micro --rounds 11 --output /tmp/v1-run1
python3 scripts/benchmark.py --suite micro --rounds 11 --replicate \
  --seed 20261123 --output /tmp/v1-run2
python3 scripts/summarize.py /tmp/v1-run1/results.json /tmp/v1-run2/results.json \
  --output /tmp/v1-summary
```

报告中的受控表对应下面四次运行（本机 CPU3）：

```sh
for case in probe16-independent-50 probe16-chain-50; do
  python3 scripts/benchmark.py --case "$case" --cpu 3 --rounds 21 \
    --seed 20261121 --output "/tmp/controlled-1-$case"
  python3 scripts/benchmark.py --case "$case" --cpu 3 --rounds 21 \
    --seed 20261123 --replicate --output "/tmp/controlled-2-$case"
done
```

完整本地交付包的完整性校验：

```sh
python3 scripts/verify_delivery.py
```

## 从源码构建 BOLT

完整 patch 已包含比例单位的前置修复，不要重复应用 `archive/patches/prerequisite-bias-units.patch`。

```sh
git checkout 3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6
git apply --check /path/to/patches/bolt-cmov-cost-model.patch
git apply /path/to/patches/bolt-cmov-cost-model.patch
cmake -G Ninja -S llvm -B build \
  -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_ASSERTIONS=ON \
  -DLLVM_ENABLE_PROJECTS='bolt;clang;lld' -DLLVM_TARGETS_TO_BUILD=X86 \
  -DLLVM_INCLUDE_TESTS=ON -DLLVM_INCLUDE_BENCHMARKS=OFF \
  -DLLVM_ENABLE_ZSTD=OFF -DLLVM_ENABLE_LIBEDIT=OFF
cmake --build build --target bolt-test-depends -j2
build/bin/llvm-lit -v --filter=cmov-conversion build/tools/bolt/test
```

构建器和依赖版本不同不保证逐字节生成相同二进制；交付二进制哈希固定在 `provenance.json`。

## 重新采样

容器重放使用已聚合 profile，不需要特权。重新采样需在允许 PMU/LBR 的 Linux 主机上，
针对与 profile 匹配的同一输入二进制运行 `perf record -e cycles:u -j any,u`，再用
`perf2bolt` 聚合：

```sh
perf record -e cycles:u -j any,u -o train.perf.data -- \
  workloads/probe16/probe chain_branch 50 20261102
perf2bolt workloads/probe16/probe -p train.perf.data -o train.fdata
```

评估时使用不同种子；未经检查的 build-id 或轨迹不匹配不能作为有效性能证据。
原始采样命令及哈希记录在 `provenance.json`；Docker 离线重放不等于容器内 PMU 采样验证。
