# k-observe-trace

K0824 · 分布式追踪 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单条嵌套调用链，最多 128 个 span。检查父子结束顺序、单调时间和重复结束。

## 架构与安装

公开接口与实现位于 [`observe_trace.k`](observe_trace.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import observe_trace;`：

```sh
k add kense-labs/k-observe-trace --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](observe_trace.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：2 层调用链中 4 种编号与 0 到 7 的结束时刻。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
