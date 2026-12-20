# k-graph-dag

K0763 · 依赖闭包 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有向图依赖闭包(可达性)计算器，从起点 BFS 计算全部可达节点掩码与数量，拒绝不存在起点。

## 架构与安装

根门面 [`graph_dag.k`](graph_dag.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import graph_dag;`：

```sh
k add kense-labs/k-graph-dag --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](graph_dag.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：起点 -1..3 与 3 节点有向图边组合共 40 组依赖闭包。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
