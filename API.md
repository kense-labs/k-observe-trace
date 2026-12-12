# 分布式追踪接口草案

建议导入名为 `observe_trace`。以下为讨论用伪签名，未承诺 K ABI。

```text
start_span(input, options) -> Result
trace_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带时间戳事件，首个夹具使用「为分布式追踪构造最小有效带时间戳事件，调用 start_span。对照组覆盖固定事件流和慢接收端」 |
| 成功 | 返回记录及统计结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缓冲满时公开拒收或丢弃统计 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
