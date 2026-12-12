# 有限域契约验证

- 实现提交 `106c41deb5f2f9ea16f6d5983b0725cae57f2a7d`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为单条嵌套调用链，最多 128 个 span。检查父子结束顺序、单调时间和重复结束。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 5 个，为假的有 27 个。
- 输入边界为2 层调用链中 4 种编号与 0 到 7 的结束时刻。
- 契约文件 SHA-256 为 `2269eec8f1b40c377d30bf1b50a62d39ae05242708f00d26f239199c866dc5fd`。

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

在临时副本把 `    if i < 0 || i >= t.n || i != t.active || now < t.clock { return false; }` 改为 `    if i < 0 || i >= t.n || i == t.active || now < t.clock { return false; }` 后，第 11 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
