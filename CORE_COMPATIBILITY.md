# Rust Core 兼容矩阵

| Dart SDK | Rust Core tag | Rust Core commit | FRB | Bridge ABI | 状态 |
| --- | --- | --- | --- | --- | --- |
| `0.1.0` | `v0.1.0` | `da335740afba6f4d3ed9848efddc622072e04ab6` | `2.13.0` | Runtime v0（未冻结） | Android/iOS Native Assets 构建已验证，ABI 尚未冻结 |
| `0.3.0` | `v0.3.0` | `d273ded3b69c6c3eb61fb396a2a265a16ff0dfc4` | `2.13.0` | Runtime + Orders + Accounts v0（未冻结） | Android/iOS Native Assets，账户查询、订阅与划转桥接已验证 |
| `0.3.1` | `v0.3.1` | `4bd99e0f5c896f27f3a1f9bfa06e4693aa4f0ed2` | `2.13.0` | Runtime + Orders + Accounts + Risk v0（未冻结） | Android/iOS Native Assets，全仓/逐仓杠杆更新桥接已验证 |
| `0.4.0` | `v0.3.2` | `4e9c9b52e4608d753a18c4fc1d979f09cec261c9` | `2.13.0` | Runtime + Orders + Accounts + Risk v0（未冻结） | Android/iOS Native Assets，撤单与提现桥接已验证 |
| `0.5.0` | `v0.3.3` | `456fd699e181752c08e2800a99db379b72d8dd96` | `2.13.0` | Runtime + Orders + Accounts + Risk + Builder v0（未冻结） | Android/iOS Native Assets，Builder code 与 Builder Fee 授权桥接已验证 |
| `0.5.1` | `v0.3.4` | `30938dc352433320e2e302f3d67e9491adeea958` | `2.13.0` | Runtime + Orders + Accounts + Risk + Builder + Typed Transport（未冻结） | Android/iOS Native Assets，Info/Exchange/WebSocket 传输桥接已验证 |
| `0.5.2` | `v0.3.4` | `30938dc352433320e2e302f3d67e9491adeea958` | `2.13.0` | Runtime + Orders + Accounts + Risk + Builder + Typed Transport（未冻结） | 新增 orderStatus Info 查询 |
| `0.5.3` | `v0.3.5` | `68a5d2a24aa3f48b55f649c0094b30956af2acc0` | `2.13.0` | Runtime + Orders + Accounts + Risk + Builder + Trigger Orders（未冻结） | Android/iOS Native Assets，止盈止损与逐仓保证金桥接已验证 |
| `0.5.6` | `v0.3.6` | `120e0b5941679983cefe5a45639e0f074537e2fc` | `2.13.0` | Runtime + Orders + Accounts + Risk + Builder + Typed Transport | 新增 perpCategories 查询 |
| `0.5.7` | `v0.3.6` | `120e0b5941679983cefe5a45639e0f074537e2fc` | `2.13.0` | Runtime + Orders + Accounts + Risk + Builder + Typed Transport | Dart 增量盘口订阅，沿用 v0.3.6 ABI |

## 规则

- 每次发布必须记录对应的 `hyper-axis` Git tag、commit 和 Native artifact SHA256。
- Dart patch 版本只能兼容相同的 Bridge ABI；ABI 变化至少提升 Dart minor 版本。
- Rust Core 返回的协议版本必须在客户端初始化时校验，不兼容时立即失败。
- 未进入兼容矩阵的 Native artifact 禁止由正式包自动下载或加载。
- 开发工具必须同时校验 tag 与完整 commit，禁止只跟随可移动分支。
- v0.1.0 源码归档 SHA256：`4efa2335e46f2e5cba59596244961b8fc8f7a922f599cacaa75b4c3847b51334`。
- v0.3.0 源码归档 SHA256：`031962cf60e3f7b37160742a1177cc5b259d8a2657d33a86a9f1a9f2497b162b`。
- v0.3.1 源码归档 SHA256：`0bdd2ef8ef697ccf4a8f3d49f65b9515c2387f3087bdbd1725c0dbf087616287`。
- v0.3.2 源码归档 SHA256：`a6d56287259a5ffba0917276aa4b06200d3895093ef265f8c39ea9f0a4365692`。
- v0.3.3 源码归档 SHA256：`1f1245e04e847d3fd89be8c8fca75e158582518d2911a8dcc3515b726ce53ca1`。
- v0.3.4 源码归档 SHA256：`423bb4907f4d8bacf01a5fb3f9c754a8dce565541fdab45b05ea89753ce42330`。
- v0.3.5 源码归档 SHA256：`53fd5a702c030c71b663bf3bd59dee16a397589e02dd06169fb3b6606306b84d`。
- v0.1.0 构建端曾应用 `libc 0.2.189` 兼容补丁；v0.3.0 起 Cargo.lock 已原生锁定兼容版本，
  Native Assets hook 不再修改上游锁文件。

- v0.3.6 源码归档 SHA256：`7cd5383f0cb1f5ecca3febf8fedc47efd96cada8392edcc558690fbf06ea163b`。
