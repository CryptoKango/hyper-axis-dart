---
name: hyperaxis-dart-bridge
description: "修改 HyperAxis Dart/Flutter SDK、FFI 绑定、Native Assets 或 Android/iOS 集成时使用。"
---

# Dart / Native 桥接

在仓库根目录工作，先读 [工程约定](../../../AGENTS.md)。只交付 Android/iOS，不据桌面测试宣称移动端通过。

1. 从 `lib/hyper_axis.dart` 公开类型追踪 `lib/src/api`、bridge 与 platform。生成类型不得泄漏给业务调用者。
2. 核对 `tool/core-version.sh`、`flutter_rust_bridge.yaml`、pubspec 与 README 兼容矩阵；固定 Git tag/commit、生成器及 SHA256，不能改为相邻本地 Rust 路径。
3. 新 API 先确认 Rust FFI 已导出；通过 `tool/generate_bindings.sh` 生成，不手改 `lib/src/generated`。同步模型、稳定异常与 DartDoc。
4. 覆盖初始化幂等/失败、句柄释放、订阅取消、不同账户 nonce 隔离、整数边界和日志开关；协议值保持十进制字符串。
5. 示例使用公开 package 导入，钱包签名由宿主承担；不把真实凭据、地址或完整请求作为日志。

## 验证

```sh
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
dart test
```
桥接变更执行 `./tool/generate_bindings.sh`、`./tool/run_native_smoke.sh`。Native Assets/平台变更按 `.github/workflows/ci.yml` 构建 Android APK 和 iOS simulator，并检查库打包位置。
报告各平台已验证/未验证；缺少 SDK 工具时保留明确阻塞，不将 Dart 单测当作原生验收。
