# 有限域契约验证

- 实现提交 `1dfc36706522c919e0b02b5afd5dcfad295687e3`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为出版物目录页 (TOC) 生成与结构校验器，验证标题层级 (1..6) 合法且页码单调非递减，拒绝倒退页码或非法层级。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 5 个，为假的有 11 个。
- 输入边界为标题层级、页码单调性与跳级页码倒退共 16 组目录生成验证。
- 契约文件 SHA-256 为 `f18a08074393797790ae720bc919d0c5c71ac2e8c4e0284c6aa3ef250eff631c`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if i > 0 && pages[i] < pages[i - 1] {` 改为 `        if false {` 后，第 13 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
