# k-embedded-freertos

K1152 · 实时内核适配 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

FreeRTOS 任务通知适配器，支持按位或（SetBits）、递增（Increment）与不覆盖写入（SetValueWithoutOverwrite）。

## 架构与安装

根门面 [`embedded_freertos.k`](embedded_freertos.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import embedded_freertos;`：

```sh
k add kense-labs/k-embedded-freertos --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](embedded_freertos.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：已有未决状态、操作模式 1..3 与通知值共 36 组 FreeRTOS 任务通知校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
