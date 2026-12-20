# k-inference-adapter

K1737 · 低秩权重加载 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

LoRA 低秩适配器权重合并器 W' = W + (alpha / rank) * B * A，校验秩与矩阵维度并输出增量 Frobenius 范数。

## 架构与安装

根门面 [`inference_adapter.k`](inference_adapter.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import inference_adapter;`：

```sh
k add kense-labs/k-inference-adapter --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](inference_adapter.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：秩 r、维度与缩放因子 alpha 组合共 24 组状态，验证 alpha=0 时基座权重保持不变。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
