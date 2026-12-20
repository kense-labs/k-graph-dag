# 有限域契约验证

- 实现提交 `c3cef4e3f95e3a8f178e3ddb9cac0163c6857cc7`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有向图依赖闭包(可达性)计算器，从起点 BFS 计算全部可达节点掩码与数量，拒绝不存在起点。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 24 个，为假的有 8 个。
- 输入边界为起点 -1..3 与 3 节点有向图边组合共 40 组依赖闭包。
- 契约文件 SHA-256 为 `45027567d4d8775afb1924b295d80f204e3c8591de2711a052e5447bad07406e`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if !vis[v] && g.adj[u * 8 + v] {` 改为 `        if !vis[v] && g.adj[v * 8 + u] {` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
