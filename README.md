# k-observe-otlp

K0825 · 遥测导出 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

OTLP/HTTP JSON 日志批次，纳秒时间戳按字符串编码，处理空成功响应，非空部分成功响应保守拒绝。无后台重试。调用方管理已连通的套接字及超时。仅本地 HTTP/1.1 模拟，要求 Content-Length，正文上限 1 MiB。无 TLS 或真实服务验证。

## 架构与安装

公开接口与实现位于 [`observe_otlp.k`](observe_otlp.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import observe_otlp;`：

```sh
k add kense-labs/k-observe-otlp --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](observe_otlp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 条记录与预算和时间戳组合，短预算不得输出部分 JSON。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
