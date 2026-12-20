# 有限域契约验证

- 实现提交 `0d9a477ccf55367781658049ea1f4235e5dbcf9d`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为LoRA 低秩适配器权重合并器 W' = W + (alpha / rank) * B * A，校验秩与矩阵维度并输出增量 Frobenius 范数。
- [独立判据及枚举](model.k) 生成 10 个观察值，期望为真的有 6 个，为假的有 4 个。
- 输入边界为秩 r、维度与缩放因子 alpha 组合共 24 组状态，验证 alpha=0 时基座权重保持不变。
- 契约文件 SHA-256 为 `dd43a321027d2adc77a9dd1431963166dee8b659584f0d9846eab67d6b69047a`。

## 结果

```text
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if m < 1 || n < 1 || rank < 1 || m > 4 || n > 4 || rank > 4 {` 改为 `    if m < 1 || n < 1 || rank < 1 || m > 4 || n > 4 || rank >= 4 {` 后，第 6 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
