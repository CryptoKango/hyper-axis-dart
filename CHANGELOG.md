## 0.5.7

- Support official l2 snapshots and compressed or plain order book diffs.

## 0.5.6

- Add the typed perpCategories query backed by Rust Core v0.3.6.

## 0.5.5 - 2026-11-06

- Add the typed `userFillsByTime` Info query for bounded fill-history pagination.

## 0.5.4 - 2026-11-06

- 新增 `userNonFundingLedgerUpdates` 强类型 Info 查询，用于安全核对充值、
  提现与非资金费率账户流水。

## 0.5.3 - 2026-11-06

- 新增原子止盈/止损触发单的准备与最终化 API。
- 新增逐仓保证金调整的准备与最终化 API。
- 新增 `historicalOrders` 与 `userFunding` 强类型 Info 查询。
- Rust Core 固定升级至 v0.3.5。

## 0.5.2 - 2026-11-06

- 新增 `orderStatus` Info 查询，支持通过十进制 `oid` 或 128-bit `cloid`
  查询订单最终状态。

## 0.5.1 - 2026-11-06

- 新增强类型 Hyperliquid Info、HTTP 响应和 WebSocket 传输 API。
- 新增 `activeAssetData`、`maxBuilderFee` 查询与实时消息解析支持。
- Rust Core 固定升级至 v0.3.4。

## 0.5.0 - 2026-11-06

- 单笔订单支持 Builder code `{address, fee}`，并由 Rust Core 校验后编码为
  Hyperliquid `{b, f}`。
- 新增 `approveBuilderFee` 的准备、外部签名验证和 exchange 请求最终化 API。
- Rust Core 固定升级至 v0.3.3。

## 0.4.0 - 2026-11-04

- 新增 Hyperliquid 撤单与提现的准备、外部签名验证和 exchange 请求构建。
- 扩展强类型 Dart 模型、bridge 门面、回归测试与 Native bridge 烟测。
- Rust Core 固定升级至 v0.3.2，并校验 commit 与源码归档 SHA256。

## 0.3.1 - 2026-11-04

- 新增 Hyperliquid 全仓/逐仓杠杆更新的准备、外部签名验证和 exchange 请求构建。
- 增加杠杆请求范围校验、严格桥接解码、单元测试与 Native bridge 烟测。
- Rust Core 固定升级至 v0.3.1，并校验 commit 与源码归档 SHA256。

## 0.3.0 - 2026-10-30

- 新增合约与现货账户查询、严格响应模型及 WebSocket 实时订阅。
- 新增 Spot/Perp USDC 划转的准备、外部签名验证和 exchange 请求构建。
- 增加递归只读的账户 WebSocket 数据、完整测试和 Native bridge 烟测。
- Rust Core 固定升级至 v0.3.0，并校验 commit 与源码归档 SHA256。

## 0.1.0

- 初始化严格的 Dart/Flutter SDK 工程结构。
- 增加稳定客户端门面和 Rust bridge 隔离接口。
- 增加强类型错误与安全日志模型。
- 固定并接入 Flutter Rust Bridge 2.13.0，生成代码与 Rust ABI 隔离。
- 增加 Native bridge 幂等初始化与 Rust 协议版本兼容校验。
- 增加限价单准备、外部签名验证与 exchange 请求生成的强类型 API。
- 增加严格 JSON 解码、跨语言整数精度保护与真实动态库冒烟测试。
- 增加 Android/iOS Native Assets 源码构建，Rust Core 通过 tag、commit 与 SHA256 三重锁定。
- Android 支持 API 24+ 的 arm64-v8a、armeabi-v7a、x86_64；iOS 支持 13+ 的
  device arm64 与 simulator arm64/x64。
- 开发态 Rust Core 自动从 GitHub 缓存，不再依赖本机相邻仓库路径。
- 增加格式化、静态分析、测试和 CI 门禁。
