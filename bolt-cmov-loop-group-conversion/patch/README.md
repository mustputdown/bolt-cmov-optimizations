# patch

当前方向的干净完整补丁：[bolt-cmov-group-conversion.patch](bolt-cmov-group-conversion.patch)。

- 基线：`3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6`（2026-11-02）。
- 内容：7 个文件——`bolt/include/bolt/Passes/CMOVGroupConversion.h`、
  `bolt/lib/Passes/CMOVGroupConversion.cpp`，以及 `MCPlusBuilder.h`、
  `X86MCPlusBuilder.cpp`、`BinaryFunction.cpp`、`CMakeLists.txt`、`BinaryPassManager.cpp`
  的集成修改。不包含 V1 的 `CMOVConversion` 代价模型源码和测试。
- 生成方式：从固定基线应用 `src/integration.patch` 再叠加 `src/bolt/` 两个新文件，
  使用 `git diff` 生成；已在全新基线上通过 `git apply --check`。
- 使用：

```sh
git checkout 3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6
git apply --check /path/to/patch/bolt-cmov-group-conversion.patch
git apply /path/to/patch/bolt-cmov-group-conversion.patch
```

- 补丁 SHA-256：`f3cb24499ec34d76f3538ca5176e6e4a54e5eb51b58e91da9f749db245a92d0e`（2026-12-19 修订，含 discovery offset 兼容性修复）。
- 历史：2026-12-12 版 SHA-256 `ea25f3c4aa2508c81c401d4af748b8428e9607fd78558752c4f1d8f4dae76546`（修复前）；旧补丁与再生成验证记录保存在
  `../archive/results/cmov-discover-offset-20261219/`。

历史上用于 2026-12-12 实验的完整补丁（含 V1 代价过滤与相关测试）保留在
`archive/results/cmov-pass-20261212/bolt-cmov-pass-complete.patch`，用于复核旧工具和旧证据，
不是当前方向的阅读入口。