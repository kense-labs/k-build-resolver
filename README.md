# k-build-resolver

K0884 · 版本求解 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

在候选版本中选择同时满足多条 SemVer 比较约束的最高版本，返回原始下标。不做传递依赖回溯。

## 架构与安装

公开接口与实现位于 [`build_resolver.k`](build_resolver.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import build_resolver;`：

```sh
k add kense-labs/k-build-resolver --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](build_resolver.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：下界与开上界 0 至 7，候选 0 到 5 的不同次序。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
