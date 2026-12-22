# 有限域契约验证

- 实现提交 `b4d7d80c304be4ab30533a9330f0dfc4d9885743`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为BBCode 论坛标记解析，支持 [b]/[i]/[u]/[code]/[quote] 嵌套栈校验、白名单标签检查与最大深度控制。
- [独立判据及枚举](model.k) 生成 25 个观察值，期望为真的有 3 个，为假的有 22 个。
- 输入边界为覆盖合法嵌套、标签错配、未知标签与超深度嵌套共 32 组样本。
- 契约文件 SHA-256 为 `0bac0e418e388edc09ac2d8e183f9ca7e8cd2c1d30513aebd9647240299fe399`。

## 结果

```text
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
states: 51 generated, 26 distinct, 0 left on queue, depth 2
actions (times enabled): Done=25 Evaluate=25
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `                if depth == 0 || stack[depth - 1] != tag_id {
                    return 3;` 改为 `                if depth == 0 && stack[0] != tag_id {
                    return 3;` 后，第 12 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
