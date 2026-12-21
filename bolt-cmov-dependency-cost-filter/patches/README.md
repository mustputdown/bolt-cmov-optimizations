# V1 · 发布补丁与定向测试

[bolt-cmov-cost-model.patch](bolt-cmov-cost-model.patch) 是 V1 的完整发布补丁，以 LLVM 提交 `3bd152ddbb6df45e0e07d6c9e9eb1573dcfd3dc6` 为构建基线。补丁包含条件比例单位修复、物理寄存器依赖代价过滤、诊断计数和定向测试。

`tests/` 中的 lit 用例用于阅读、定位和验证。下游应用完整补丁时，按[源码构建说明](../README.md#从源码构建-bolt)操作。独立单位修复补丁用于构造归因对照，验证记录给出测试口径。 [验证记录](../docs/VALIDATION.md)
