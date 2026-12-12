# k-observe-otlp

K 语言的遥测导出库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

OTLP/HTTP JSON 日志批次，纳秒时间戳按字符串编码，处理空成功响应，非空部分成功响应保守拒绝。无后台重试。调用方管理已连通的套接字及超时。仅本地 HTTP/1.1 模拟，要求 Content-Length，正文上限 1 MiB。无 TLS 或真实服务验证。

## 使用

```k
import observe_otlp from "kense-labs/k-observe-otlp@main";
```

[实际接口](observe_otlp.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为3 条记录与预算和时间戳组合，短预算不得输出部分 JSON。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
