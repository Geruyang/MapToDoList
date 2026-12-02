# 行迹 Waypoint

原生 iOS 地图待办：把地点、时间、提醒和行程放在一起。首版面向海外市场，英文优先，支持简体中文。SwiftUI · iOS 17+ · 无第三方运行依赖。

## GitHub 源码与发行快照

仓库地址：[Geruyang/MapToDoList](https://github.com/Geruyang/MapToDoList)。官网入口：[Waypoint 支持网站](https://geruyang.github.io/MapToDoList/)。

本仓库保存 App 全部源码、Xcode 工程、单元/集成和 UI 测试、配置、开发与发行文档、精选发布截图，以及 `distribution/` 下的现有 Build 2/3/4 发行文件。当前源码版本为 **1.0.2（构建 7）**。

历史发行 IPA、归档、导出配置和 SHA-256 清单见 [distribution/README.md](distribution/README.md)。

GitHub 快照不包含原始 `.xcresult`、设备测试录屏、未筛选的诊断截屏、DerivedData、编译中间文件或秘密凭据。完整源码不依赖这些历史大文件来编译。`website/` 是支持站点源码，与 App 运行后端无关。

## 打开与运行

用 Xcode 27.2 打开 `MapToDo.xcodeproj`，选择 `MapToDo` scheme 和 iPhone 模拟器运行。GitHub Actions 提供 iOS 27.2 SDK 构建和模拟器测试，可从 Actions 手动触发。工程由 `project.yml` 生成；修改工程结构后执行 `xcodegen generate`。首次真实启动是空数据；API Key 不随项目提供。

```sh
xcodegen generate
python3 scripts/memory_guard.py -- xcodebuild -project MapToDo.xcodeproj -scheme MapToDo -destination 'generic/platform=iOS Simulator' -jobs 1 CODE_SIGNING_ALLOWED=YES CODE_SIGN_IDENTITY=- build
```

仅 Debug 可用的演示启动参数：`--uitesting --reset-data --seed-demo --demo-access`。使用独立数据文件、明确演示横幅；Release 不包含此权益绕过。正式版的功能均可直接使用。

## 功能

- Apple MapKit 搜索、地图选点与待办标记，事项增删改、完成状态和 Apple 地图导航。
- 提前提醒、声音/静音/时效模式、本地权限控制、最近60条提醒队列。更多事项在下一次打开App时补充排程；系统设置影响最终投递。
- 日期范围导出纯文本、Markdown、ICS，复制到剪贴板或系统分享；所有用户均可免费导出。
- 固定约会保持时间，灵活事项在时间窗内排程，MapKit ETA与WeatherKit缓冲、冲突与降级解释。单次最多8项，限制路网请求数量；分段规划长行程。
- 首版支持 GLM / Qwen / DeepSeek / OpenAI 可选规划。密钥放系统钥匙串，模型可选、在线刷新、手动输入。仅主动选中并生成的事项发送云端，备注和坐标不发送。
- 当前与事项时刻天气，Apple Weather归属，超出预报范围明确不可用。
- App 所有功能免费，无订阅、试用或购买门槛。可选 AI 使用自带 API Key，服务商可能另行收费。

## 必须完成的发行配置

1. 将 Signing Team 与 bundle ID 调整为正式发行身份；启用 WeatherKit 和 Time Sensitive Notifications capability。原生 WeatherKit需要对应App ID服务开通，单纯写entitlement不等于服务已经可用。
2. App Store Connect 下载价格应为免费，免费版不关联订阅审核商品；历史订阅销售状态需在后台核验。
3. 历史 StoreKit 代码仅在 Debug 中保留供回归测试，Release 不包含购买逻辑。
4. 各 AI 厂商 API 按其账户额度另行收费，App 免费不代表第三方 API 免费。
5. 填写真实开发者联系信息、支持URL、公开隐私政策URL及App Store隐私问卷，校核各发行地区服务可用性。[免费版发行记录](docs/release/FREE-RELEASE-STATUS.md)收录签名验证、订阅下架及审核回执。

## 架构与协作

- `MapToDo/Core/`：TaskItem、TaskStore原子本机存储、AccessPolicy。
- `MapToDo/Features/`：Map、Reminders、Export、Planning、AI、Weather、Home、Settings、Subscription。
- `MapToDo/Design/`：浅深色主题和基础组件。
- `MapToDoTests/`、`MapToDoUITests/`：算法/存储/导出/权益/天气与真实UI测试。
- `docs/design/INTERFACES.md`：共享接口契约。
- `docs/design/UI-SPEC.md`：全页面视觉与交互方案。
- `docs/superpowers/`：产品方案及实施分工。
- `docs/testing/`：独立模拟器与真机矩阵、日志与已知未执行项。

当前测试的真实通过/失败/未执行状态，以测试报告及 `.xcresult` 为准；代码存在不等于联网能力、真机通知或生产购买已验收。

## 发布前迭代与资源限制

首版之后继续功能回归、真机联调、视觉与无障碍修复，再准备发行候选。发布门槛与外部依赖见 `docs/release/RELEASE-READINESS.md`。

本机最多同时运行一个构建/测试和一个模拟器，构建使用 `-jobs 1`、测试关闭并行。`scripts/memory_guard.py` 在估算内存低于68%时才启动，达到78%中断自己的子进程，为用户要求的80%留余量；它是采样保护，不是操作系统硬配额。测试结束关闭该轮模拟器，勿终止用户其他应用。
