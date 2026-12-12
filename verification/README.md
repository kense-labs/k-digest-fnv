# 有限域契约验证

- 实现提交 `50dc287fe658bdc1bce6f5fda78786ced4704b85`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 https://www.rfc-editor.org/rfc/rfc9923 的稀疏素数和初值支持 32、64、128、256、512、1024 位 FNV-1 与 FNV-1a，同时提供 FNV-0。按小端输出，支持分段与快照。拒绝未知名称及其他宽度。仅用于非加密散列。
- [独立判据及枚举](model.k) 生成 196 个观察值，期望为真的有 126 个，为假的有 70 个。
- 输入边界为六种标准宽度与一个错误宽度、三种运算顺序或初值与一个错误名、七种输入长度。用 Python 任意精度整数模乘独立生成固定向量，核对整块、分段与失败保留。另测 abc、foobar 和失败后继续。
- 契约文件 SHA-256 为 `5d1076ed6000a64999f065ced4b90bf1c545581fb7eadf910937cbaea80bcb64`。

## 结果

```text
states: 391 generated, 196 distinct, 0 left on queue, depth 2
actions (times enabled): Done=195 Evaluate=195
VERDICT: PASS
states: 393 generated, 197 distinct, 0 left on queue, depth 2
actions (times enabled): Done=196 Evaluate=196
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `carry = v >> 8` 改为 `carry = v >> 9` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
