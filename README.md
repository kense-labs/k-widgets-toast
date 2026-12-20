# k-widgets-toast

K1227 · 临时提示 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

临时提示队列与自动消失计时器，限制最大可见数量、按优先级入队并拒绝空提示或非正持续时长。

## 架构与安装

根门面 [`widgets_toast.k`](widgets_toast.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import widgets_toast;`：

```sh
k add kense-labs/k-widgets-toast --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](widgets_toast.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前队列长度、最大并发数、持续时长与禁用标志共 48 组提示排队验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
