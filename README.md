# k-build-resolver

K 语言的版本求解库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

在候选版本中选择同时满足多条 SemVer 比较约束的最高版本，返回原始下标。不做传递依赖回溯。

## 使用

```k
import build_resolver from "kense-labs/k-build-resolver@main";
```

[实际接口](build_resolver.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为下界与开上界 0 至 7，候选 0 到 5 的不同次序。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
