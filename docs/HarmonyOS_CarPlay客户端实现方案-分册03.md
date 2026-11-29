# HarmonyOS 手机 CarPlay 客户端实现方案（分册 03）

[返回目录](HarmonyOS_CarPlay客户端实现方案.md) · [上一册](HarmonyOS_CarPlay客户端实现方案-分册02.md) · [下一册](HarmonyOS_CarPlay客户端实现方案-分册04.md)

## 13. 工程结构与数据契约

以下为拟建结构，不是已创建的工程：

```text
entry\src\main\ets\                         # 仅放系统入口和平台桥接
  entryability\EntryAbility.ets
  vehicle\VehicleShellAbility.ets
  bridge\PlatformBridge.ets                   # Stage 系统调用桥接：虚拟屏生命周期、指定 displayId 启动等

entry\src\main\cpp\                         # C/C++ NDK 原生核心
  bridge\NapiBridge.cpp
  platform\CapabilityProbe.cpp
  session\SessionCoordinator.cpp
  protocol\ProtocolCore.cpp
  protocol\AuthenticationPolicy.cpp
  apps\AppRegistry.cpp
  apps\LaunchCoordinator.cpp
  render\SourceSurfaceAdapter.cpp
  render\DisplayComposer.cpp
  media\VideoEncoder.cpp
  media\NalAdapter.cpp
  media\AudioPipeline.cpp
  media\MediaSendScheduler.cpp
  media\AudioStreamSender.cpp
  media\VideoStreamSender.cpp
  media\MediaSessionAdapter.cpp
  input\EventRouter.cpp
  input\InputTargetAdapter.cpp
  transport\ControlTransport.cpp
  transport\ScreenTransport.cpp
  diagnostics\LogCollector.cpp
  diagnostics\CaptureWriter.cpp
  diagnostics\CaptureExporter.cpp
  ui\phone\PhoneClientRoot.cpp
  ui\phone\ConnectionHomeView.cpp
  ui\phone\DevicePickerView.cpp
  ui\phone\DisplayProfileSettingsView.cpp
  ui\phone\AuthenticationSettingsView.cpp
  ui\phone\CaptureSettingsView.cpp
  ui\phone\LogListView.cpp
  ui\phone\LogDetailView.cpp
  ui\phone\AppCompatibilityView.cpp
  ui\phone\AboutView.cpp
  ui\vehicle\VehicleShellRoot.cpp
  ui\vehicle\DashboardView.cpp
  ui\vehicle\DockView.cpp
  ui\vehicle\AppsGridView.cpp
  ui\vehicle\NavigationFullscreenView.cpp
  ui\vehicle\SplitNavMusicView.cpp
  ui\vehicle\WeatherCardView.cpp
  ui\vehicle\MusicCardView.cpp
  ui\vehicle\VehicleLayoutEngine.cpp
  ui\vehicle\VehicleThemeRenderer.cpp
  CMakeLists.txt
```

UI 文件按界面和组件拆分：`PhoneClientRoot` 只路由手机端页面；每个 `*View` 只实现对应页面或车机组件的绘制、布局和语义动作出口；`VehicleShellRoot` 只组合车机组件与切换场景，不承载 Dashboard、网格、分屏等全部实现。手机端连接主页与车机 Dashboard 不共用页面组件；车机 Dock、天气卡片、音乐卡片和导航/分屏页面分别维护。View 不直接处理协议、Socket、平台权限或跨 APP 启动，这些工作交给相应 Coordinator/Adapter。Stage `PlatformBridge.ets` 必须承接公开 API 尚无 NDK 对等入口的操作，包括虚拟屏创建/销毁/Surface 绑定和带 `StartOptions.displayId` 的 UIAbility 启动；NDK `OH_DisplayManager` 用于其文档公开的显示信息/状态等能力，不假设它可创建虚拟屏。屏幕联合录制能力查询和音视频处理仍由经目标 SDK 验证的 C/C++ API 承担。

### 13.1 文件大小、职责与命名约定

- 手写生产代码文件以 **300 行以内为目标**（按非空代码行估算）；超过 400 行必须检查并按职责拆分，任何手写源文件不得超过 500 行。只有不可手改的生成文件或第三方原始文件可例外，并须留在单独目录、标明来源；不得把多个职责合并来规避行数限制。
- 每个 `.cpp/.ets` 文件只放一个主要组件、类或明确单一职责；对外接口与实现分别使用同一职责的 `.h/.cpp` 配对。不要为了压行数把一个组件拆成大量无独立职责的小文件。
- 命名采用明确的领域 + 组件/用途 + 角色后缀，如 `ConnectionHomeView.cpp`、`SplitNavMusicView.cpp`、`CaptureWriter.cpp`。UI 页面/卡片/容器按实际组件单独成文件；共享布局或主题逻辑也使用明确范围名，如 `VehicleLayoutEngine.cpp`，不得以一个巨型 `VehicleShell.cpp` 包办全部画面。
- 禁止无上下文的 `common.cpp`、`utils.cpp`、`helper.cpp`、`manager.cpp`、`misc.cpp`、`temp.cpp` 等模糊文件名。确需共享代码时，按所属领域和单一用途命名并放入对应目录；测试按模块路径镜像拆分，不能与生产实现混放。

```text
AppCapability
  verifiedLaunchTarget
  supportedDisplayModes
  rawInput: supported | unsupported | unverified
  semanticActions[]
  mediaSessionAccess
  continuity: tested | failed | unverified
  testedAppVersion / deviceApi

VerifiedLaunchTarget
  appId
  entryKind: explicitWant | officialAppLink
  bundleName / exportedAbilityName (if verified)
  officialUriTemplate? / allowedParameters[]
  supportedTargets[] / supportedDisplayModes[]
  testedAppVersion / deviceApi / verificationStatus

TouchTransformProfile
  displayUuid / touchHidUuid / reportIds[]
  xMin / xMax / yMin / yMax / axisOrder / axisInversion
  orientation / nativeWidthPixels / nativeHeightPixels
  nativeToOutputMatrix / sourceTileInverseMatrix
  visibleMask / safeArea / profileGeneration / verificationStatus

VehicleDisplayProfile
  displayUuid
  nativeWidthPixels / nativeHeightPixels
  selectedPresetId
  outputWidthPixels / outputHeightPixels
  maxFPS? / orientation
  verifiedModeIds[]
  actualCodec / actualFrameSize?
  visibleMask / safeArea / contentTransform

NavigationProjectionState
  targetAppId
  sourceDisplayId / sourceGeneration
  presentationMode
  sourceVisible
  appProvidedResumeToken?

FeatureStatus
  grantedPermissions / approvedAcl
  connection / rendering / input / launch / audio
  unavailableReason
```

所有恢复标识与功能状态都属于本应用内部数据，不替代第三方APP的私有导航状态，也不新增CarPlay线上字段。

## 14. 尚需产品输入

目标已固定为 HarmonyOS 7.0／API 26、NDK 原生优先和用户给出的首批应用名单；仍需固定具体手机型号及系统构建、车机型号/连接方式、先验虚拟屏录制的设备及 API/授权方式、首次验收的地图/播放器版本、受限公开 ACL 审批及应用公开合作入口。系统营销名称与运行时 API 数值仍应通过设备实际信息确认，不因目标版本推断所有 SystemCapability 可用。

即使选择普通公开API，也应分别回答“可申请但尚未获批”“该Phone不支持”“目标APP没有接口”“尚未测试”。这些状态不是同一类不可用，也不能合并成“有权限就能实现”。特殊屏幕的目标车型、分辨率/方向、有效可视轮廓及车机实际输出映射也需在目标设备测量；2024–2026 款君越大连屏是用户提出的适配示例，不据此推断具体车型/配置的圆弧边界、像素尺寸或协议能力。CarPlay 透明背景也仍未证实：必须分别确认协商的视频像素格式/编码是否带 alpha、发送端编码/传输是否保留 alpha、接收端是否保留并合成 alpha 到车机背景；完成端到端实机验证前仅提供不透明背景。

## 15. 公开 API 资料与确认范围

以下为本方案能力条件的公开资料；接口是否可用于指定手机、应用场景及产品，还须实际验证与审批。

| 项目 | 官方资料 | 用途及限制 |
|---|---|---|
| 虚拟屏 | [HarmonyOS display](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/js-apis-display.md)、[受限开放权限](https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/restricted-permissions.md) | Phone API 16+；`ACCESS_VIRTUAL_SCREEN` 可按适用场景申请，批准并非自动；虚拟屏 API 走 ArkTS Stage 层；用户已验证单屏虚拟屏可录制 |
| Phone NDK 显示管理 | [OH_DisplayManager C API](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/capi-oh-display-manager-h.md) | 文档提供屏幕信息与显示状态相关能力；未提供虚拟屏创建/销毁生命周期 API |
| 指定屏幕启动 | [StartOptions](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/js-apis-app-ability-startoptions.md)、[UIAbilityContext](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/js-apis-inner-application-uiabilitycontext.md)、[组件启动规则](https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/component-startup-rules.md) | `displayId` 指定启动屏幕，不承诺移动现有实例或保留导航状态；启动仍受前台、导出与系统规则约束；API 26 `splitRatio` 不保证 Phone 第三方分屏 |
| 后台启动 | [组件启动规则](https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/component-startup-rules.md)、[长时任务](https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/continuous-task.md) | 前后台、组件导出与任务条件须分别满足；后台启动特权仅系统应用可申请 |
| 手机输入注入 | [输入事件接口](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/js-apis-inputeventclient.md)、[C 输入接口](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/capi-oh-input-manager-h.md) | API 26 Phone 的 `createTouchController` 明确不支持（返回 801）；`INTERCEPT_INPUT_EVENT` 的设备范围扩展是拦截能力，不是向第三方 APP 注入输入；不能按模块的 Phone 标识推定注入可用 |
| 旧无障碍路径 | [AccessibilityExtensionContext](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/js-apis-inner-application-accessibilityextensioncontext.md)、[GesturePath](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/js-apis-accessibility-gesturepath.md) | 所查手势注入接口已废弃；GesturePath 不包含目标 displayId，不能证明虚拟屏注入可用 |
| 跨应用媒体控制 | [AVSession API](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/arkts-apis-avsession-f.md) | Phone API 23+ 可评估受限 ACL `MANAGE_MEDIA_RESOURCES_FOR_PUBLIC`；并非所有播放器都有可枚举、可控制的会话 |
| 显示/多屏录制 | [AVScreenCapture C API 流程](https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/avscreencapture-c-basic-process.md) | API 24+ `OH_MultiDisplayCapability` 用于查询选中多屏是否支持联合录制及联合尺寸；联合录制结果不是逐显示器独立画面源；用户已验证单屏虚拟屏可录制 |
| 系统内录 | [AudioCapturer 系统内录](https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/implement-system-audio-recording.md) | API 26.0.0 起支持 ArkTS 与 C/C++ 系统内录；启动授权异步返回，遵守媒体类别和隐私过滤；没有按指定第三方 APP 隔离的官方保证 |
| 蓝牙传输候选 | [Bluetooth connection API](https://developer.huawei.com/consumer/cn/doc/doccenter-references/api/js-apis-bluetooth-connection.md) | Phone 可评估 RFCOMM/SPP 等标准蓝牙 Socket；不证明 iAP2、MFi 或目标车机互通 |
| Apple 产品范围 | [Apple CarPlay 开发者信息](https://developer.apple.com/carplay/) | 用于确认官方产品/应用开发入口范围，不证明鸿蒙发送端兼容或授权 |
| CarPlay 地图模板与透明背景 | [CPMapTemplate](https://developer.apple.com/documentation/carplay/cpmaptemplate) | 文档描述地图内容与模板控件/导航背景色；这不等于证明通用 CarPlay 视频像素带 alpha，也不证明任意接收端会将透明区域合成到原生车机背景 |

以上平台资料核对时间为 2026-10-31，包含官方 `StartOptions` 对 `displayId` 的定义及 API 26 `splitRatio` 的设备限制、组件启动规则、虚拟屏权限与生命周期、Phone NDK 显示管理接口边界、API 24 多屏联合录制能力查询、API 26 C/C++ 系统内录授权流程、Bluetooth RFCOMM/SPP API，以及 Phone 输入注入限制。版本指文档所列接口起始或设备支持条件，不代表每台手机、每个APP或该项目的权限申请均已通过。用户确认单屏虚拟屏可录制；这不证明多屏独立源采样、Dashboard 合成、按 APP 音频隔离或第三方触摸注入。本方案尚未创建应用工程，未自行执行 HarmonyOS 编译、车机连接、多屏合成、跨应用注入或导航连续性测试。

## 16. 认证校验与调试设置

### 16.1 设置模型

设置页仅在开发/内部测试构建中提供对端身份校验开关，供合法测试接收端和测试凭据的调试；发布构建不得关闭证书链、MFi 对端签名或 Pair 身份校验。开发构建默认严格验证，关闭开关以本机与当前会话为作用域，须逐项确认，并在连接期间持续显示 `UNVERIFIED / 不可信连接`。会话结束、应用重启或设备切换后恢复严格验证，不静默继承关闭状态。更改策略时结束受影响会话，清理临时密钥与认证状态，再以新策略重连；不可把已验证/未验证状态复用于另一条连接。

| 设置项 | 发布构建与严格模式（默认） | 开发/内部测试构建的调试开关 |
|---|---|---|
| 对端证书链/信任锚 | 始终校验证书链、有效期、绑定身份；不提供关闭入口 | 经逐项确认可跳过本地链/信任锚检查；明确标记未验证，不将该身份加入可信列表 |
| 对端 MFi 证书/challenge 签名 | 按当前角色及可用认证资料校验；不提供关闭入口 | 仅在**本地负责验证对方**的认证分支，可跳过对应本地身份/签名验证并记录被跳过的检查 |
| Pair-Setup / Pair-Verify 身份签名 | 始终校验已绑定身份与签名；不提供关闭入口 | 经用户确认后可跳过本地对端身份签名检查，标记该连接不可信；不得静默跳过 |
| 帧长度、解析边界、proof、ECDH 输入有效性、AEAD tag、nonce 计数 | 始终严格 | 始终严格；失败终止对应阶段/连接，不提供关闭开关 |

MFi 不是一个可通过关闭本地检查替代的通用开关：当车机要求**手机提供合法证书或 challenge 签名**时，对方仍会独立验证；手机不拥有有效材料就无法仅凭设置让真实车机认证通过。手动关闭校验不得伪造证书/认证成功、生成他方签名或冒充已授权设备。证书无法访问、远端拒绝或认证失败均保留真实结果；可以用合法测试接收端与测试凭据进行负向测试。

安全限制：发布构建始终严格验证；开发/内部测试构建的不可信连接不保存为长期可信配对、不自动重连到未知设备、不将 `UNVERIFIED` 显示为已认证，并在跳过校验前明确提示身份冒充、凭据及媒体泄露风险并取得用户主动确认。调试设置只作用于当前会话。涉及敏感数据的功能须提示用户并征得授权；日志记录禁用检查的类型和状态，而不记录密钥。

### 16.2 原生策略接口

```text
AuthenticationPolicy
  buildFlavor: RELEASE | DEVELOPMENT | INTERNAL_TEST
  releaseBuildForcesStrict: true
  debugBypassControlsVisible: buildFlavor != RELEASE
  userConfirmedForCurrentSession: bool
  defaultPolicy: STRICT
  verifyPeerCertificateChain: bool
  verifyPeerMfiSignature: bool
  verifyPairIdentitySignature: bool
  connectionTrust: AUTHENTICATED | UNVERIFIED | FAILED

apply(newPolicy): stop affected session → clear ephemeral state → reconnect
```

这些字段是 C++ 内部策略，不是修改线上协议。所有失败必须按当前状态及角色返回真实结果；不得用本机日志标记替代对端认证完成。

## 17. TX/RX RAW 与解析日志系统

### 17.1 两类日志

- **普通运行日志**：默认启用，记录状态、错误、方法/消息 ID、长度、方向和耗时；默认脱敏，不包含凭据、认证原文、私人媒体内容或精确定位。
- **完整会话抓取**：满足用户“每次交互的 TX/RX RAW 与解析后数据都要有”的需求。测试版和正式版都可由用户在设置中主动开启；正式版默认关闭，开启前必须明确提示敏感信息与空间开销并取得用户确认。开启后对该会话所有纳入范围的双向实际收发记录完整原始字节，同时记录解析结果或明确的解析失败；包括 iAP2、RTSP/HTTP、Event、Timing、type 130、音频、视频数据。覆盖范围由 UI 明示，不能悄悄对媒体采样或只记头部却称完整。

RAW 可以包含 Wi-Fi 密码、设备身份、认证消息、可重放数据、位置、音乐音频及屏幕内容；即使是密文也可能涉及隐私。正式版完整抓取默认关闭，用户可明确开启、停止、删除及导出；不自动上传网络、不写系统公共日志。若用户只允许脱敏日志，不可称其为完整 RAW。

若要求覆盖整个连接，用户须在启动蓝牙/iAP2 会话之前开启抓取；中途开启或主动停止时，标记 `PARTIAL`、开始/结束时间和已知缺失阶段，不能补造开启前的数据。覆盖全部路径与方向的会话才可标为 `COMPLETE`。

### 17.2 记录位置与语义

```text
TX: 业务对象 → 编码明文 → 加密/封装 → Socket/SPP 写调用接受的字节
RX: Socket/SPP 读调用返回的字节 → 解密/重组 → 协议解码 → 业务事件
```

- **传输接口 RAW**：在 Socket/SPP 读写 API 边界按字节流/数据报记录方向、分段、长度、时间戳、通道 ID 和精确字节；短写、零长度、错误与重试单独记录。这里的 RAW 是应用可见的传输载荷，不是网卡空口/物理线路抓包；TCP/IP、TLS/系统蓝牙封装、重传及对端实际收到状态不一定能从应用读写 API 观察到。写调用接受数据不代表对端已收到。TCP 读写片段不自动等于完整协议消息；按连接偏移与序号关联重组。
- **解析结果**：记录解密/解帧后的消息类型、CSeq、session ID、TLV/plist/字段、错误及关联传输范围；无法解密或未知格式保留 `PARSE_ERROR/UNKNOWN` 和 RAW，不能凭猜测填字段。用户启用完整抓取时，可记录已授权的协议明文字节与解析值，但这是含敏感信息的单独视图。
- **媒体与输入**：完整抓取保存全部实际视频/音频数据报/流片段及可解码的 RTP/帧头信息；不保证压缩/加密 payload 都能解析成业务内容。HID 同时保存原始 report 与解析后的 UUID、触点/按键；位置和画面同样按敏感内容保护。
- **本地操作与系统事件**：非网络动作记录应用内部事件及结果，不伪造不存在的 TX/RX；接口权限被拒、第三方输入不支持与事务响应分别留痕。
- **密钥边界**：不记录配对私钥、session secret、密钥存储内容、AEAD key 或进程内凭据；完整 wire 捕获仍可能含线上明文凭据，不能声称完全无敏感信息。

建议统一 C++ 数据模型：

```text
CaptureRecord
  sessionId / connectionId / streamId / generation
  timestampMonotonicNs / wallClockForCorrelation
  direction: TX | RX | LOCAL
  layer / endpoint / transport: TCP | UDP | RFCOMM | LOCAL
  streamOffset? / datagramSequence? / transferredLength
  wireBytesExact? / plaintextBytesWhenAuthorized?
  parseStatus: OK | PARTIAL | UNKNOWN | ERROR
  decodedFields? / relatedWireRanges[] / error
  trustState / policyId
```

64 位序号、偏移、时间戳和十六进制字节在 NDK 以 `uint64_t`/字节数组处理；导出 JSON 中超过安全整数范围的 u64 使用字符串，RAW 独立保存二进制并用偏移关联，避免 JS Number 精度损失。N-API 只传受控句柄和低频状态。

### 17.3 持久化、导出与完整性

1. 完整抓取写入应用私有目录，使用经系统密钥存储保护的独立抓取数据密钥和经过验证的 AEAD 加密；每个块 nonce 唯一，文件轮转/重启不可复用 key+nonce。数据密钥以系统密钥包装后与归档关联，便于后续用户查看/导出；会话结束清除内存中的明文数据密钥，删除日志时同时删除对应包装密钥。不落明文临时文件，抓取密钥不能与协议会话密钥混用。
2. 明文 RAW、解析值、媒体内容默认不得放在 hiLog、崩溃报告或公共目录；日志查看页面按层/方向/会话筛选，显示十六进制与解析树。
3. 导出必须由用户显式操作并再次提示敏感内容；默认导出脱敏包。选择**完整 RAW 导出**时使用加密归档、独立用户口令与标准密码 KDF（选用目标平台受支持的实现），通过系统文件选择保存；不能在未征得用户授权时发给远程服务。
4. 设置可配置保留周期、空间上限和分卷；写入采用后台有界队列，不阻塞媒体实时线程。队列溢出、写盘失败、磁盘已满或权限撤销，明确记录缺失范围并停止/标记抓取 `INCOMPLETE`，UI 告警；绝不能静默丢包仍称全量。若要求零丢失，必须针对目标设备容量/吞吐预留并验证，实时媒体性能与磁盘限制不能靠文档保证。
5. 导出 manifest 包含格式版本、会话/分卷号、时间范围、记录总数、丢失/截断标记与哈希；哈希用于发现意外损坏，不能单独证明真实性。设备签名或远端验签只作为另行设计功能。

## 18. 其他系统模块与验收

| 系统模块 | 功能及状态 |
|---|---|
| 电源/后台/车机断连 | 合法长时任务、屏幕状态、车机点火/断链、前后台切换及受控重连；不把长时任务当后台拉起许可 |
| 音频焦点/路由/来电 | 播放冲突、导航提示混音、车机与手机输出设备变更、电话打断后恢复；隐私通话音频不强制内录 |
| 权限与隐私中心 | 蓝牙、虚拟屏 ACL、录制、媒体会话、文件访问的申请/拒绝/撤销状态；给出受影响功能而非反复弹窗 |
| 网络健康与发现 | Wi-Fi/AP 切换、IPv4/IPv6、端口变化、Bonjour 重发现、分层超时与退避；不保存明文 Wi-Fi 口令到日志 |
| 性能与热管理 | 统计采集/编码/合成/发送时延、音视频时间戳偏差、分流队列深度、阻塞/丢包/丢帧、内存、磁盘与设备热状态；超载时明确降级并保持安全清理 |
| 输入与安全 | HID descriptor、触点 cancel、Dock/分屏区域命中、驾驶场景下交互限制；不得将车机触摸注入手机主屏 |
| 无障碍与可读性 | 本应用按钮语义、焦点、字体和对比度；不借无障碍机制绕过第三方输入权限 |
| 会话/信任与诊断 | 正式版默认严格认证；用户明确警告确认后可对当前会话关闭指定校验并持续显示不可信状态；完整日志需用户主动开启和加密导出 |
| 应用兼容与更新 | 导航/音乐每版本的入口、安装、媒体能力、分屏和迁移矩阵；更新后能力重测 |

额外验收：发布包确认身份校验始终开启且无关闭入口；开发/内部测试包验证默认严格校验、用户确认后的单会话调试开关、持续不可信状态、会话结束恢复严格模式、对端拒绝不被掩盖以及 AEAD tag 失败仍终止。日志以已知 TCP 分片、UDP 数据报、iAP2 和 plist 样本做 TX/RX RAW 逐字节回放对比，并模拟短写、解析失败、队列满、磁盘满及导出/口令错误。多屏/媒体性能、分屏焦点、目标APP兼容及驾驶场景需要真实设备测量，不能因单屏录制已验证就宣称全部通过。

## 19. UI 设计（手机端与车机端分开）

### 19.1 界面边界与共同约定

本章是集中维护的 UI 规格，分成两个独立产品界面：

1. **手机端连接客户端**：负责建立/结束连接，以及从“…”菜单进入设置、日志、关于等辅助页面。主页不是车机 Dashboard 的遥控器，不显示车机画面预览，不把手机桌面或其他 APP 镜像到车机。
2. **车机端投屏 UI**：由独立的车载 Shell 和合成器绘制 Dashboard、Apps 网格、导航全屏和导航+音乐分屏。它不是手机端页面放大版；连接页、手机状态栏、设置/日志/关于菜单不出现在车机画面。

示意图为设计线框，不是已运行截图。设备名称、天气、播放器、状态和数值均为占位；只有实际检测成立后显示“已连接”“已认证”“可控制”等状态。颜色之外使用文字和图标表达状态；导航及音乐源画面属于第三方 APP，本应用不得伪造其内部数据。

