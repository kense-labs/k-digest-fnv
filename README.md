# k-digest-fnv

K0312 · 轻量哈希 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.rfc-editor.org/rfc/rfc9923 的稀疏素数和初值支持 32、64、128、256、512、1024 位 FNV-1 与 FNV-1a，同时提供 FNV-0。按小端输出，支持分段与快照。拒绝未知名称及其他宽度。仅用于非加密散列。

## 使用与验证

在消费项目运行 `k add kense-labs/k-digest-fnv` 和 `k lock`，然后在源码中使用 `import digest_fnv;`。

[实现](digest_fnv.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

六种标准宽度与一个错误宽度、三种运算顺序或初值与一个错误名、七种输入长度。用 Python 任意精度整数模乘独立生成固定向量，核对整块、分段与失败保留。另测 abc、foobar 和失败后继续。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
