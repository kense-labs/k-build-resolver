# 有限域契约验证

- 实现提交 `403114434aa5edac6d9d5cff2fb8a8ff12d745b8`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为在候选版本中选择同时满足多条 SemVer 比较约束的最高版本，返回原始下标。不做传递依赖回溯。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 27 个，为假的有 37 个。
- 输入边界为下界与开上界 0 至 7，候选 0 到 5 的不同次序。
- 契约文件 SHA-256 为 `aac23460b85cae844173dbda5aca69e3373b75a28cedc92b889712996fd4664d`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if ok && (best < 0 || compare(versions[j], versions[best]) > 0) { best = j; } }` 改为 `        if ok && (best < 0 || compare(versions[j], versions[best]) < 0) { best = j; } }` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
