# CarPlay 发送端与 USB / 无线协议深度分析（分册 02）

[返回目录](CarPlay发送端与USB无线协议深度分析.md) · [上一册](CarPlay发送端与USB无线协议深度分析-分册01.md) · [下一册](CarPlay发送端与USB无线协议深度分析-分册03.md)

### 6.3 外部 iAP2 项目交叉核对

对照用户提供的 [wiomoc/iap2](https://github.com/wiomoc/iap2) 与 [HaToan/carplay-wifi-extractor](https://github.com/HaToan/carplay-wifi-extractor)：**两者的 iAP2 核心结构与本文第 5–6 节大体一致；它们不是完整 CarPlay AirPlay/媒体发送栈。** extractor 包含与 wiomoc 项目相同的 CSM/Wi-Fi 模块代码，同时增加 phone-role client；因此二者不是完全独立的两份协议证据。

| 检查点 | 源码核对结果 | 与本文关系/注意事项 |
|---|---|---|
| Link 层 | 两份 Python 实现都有 `FF 55 02 00 EE 10` detection marker、`FF 5A` Link frame、序号/ACK、校验和及 SYN 参数协商。 | 与 §6.1 的分层描述吻合。但 extractor README 把 `FF 55...` 标成 SYN/SYN-ACK，并省略真实 `FF 5A` header 中的 control/session 字段；实际源码将 marker 检测与后续 Link SYN 分开，应以代码而非 README 图为准。[wiomoc link layer](https://github.com/wiomoc/iap2/blob/master/iap2/link_layer.py)、[extractor client link layer](https://github.com/HaToan/carplay-wifi-extractor/blob/main/example/iap2/link_layer_client.py)、[extractor README](https://github.com/HaToan/carplay-wifi-extractor/blob/main/README.md)。 |
| CSM 格式 | `0x4040`、总长、message ID；参数头按 `length`、`parameterId`、value 编码。 | 与本文 §6.1 的 CSM 格式一致。README 的 TLV 图将 Tag 放在 Length 前，与它自己的 serializer/parser（先读写 length，再 parameter ID）不一致。[wiomoc CSM codec](https://github.com/wiomoc/iap2/blob/master/iap2/control_session_message/__init__.py)。 |
| 无线 Wi-Fi 配置 | `0x5702` 请求、`0x5703` 响应；字段含 SSID、passphrase、security type、channel。 | 与本文 §5.3 一致。源码按 CSM 参数序列编码，应用层没有额外加密层；这不等于可断言 Bluetooth 空口必然明文，因为链路加密取决于蓝牙连接状态。[Wi-Fi CSM](https://github.com/wiomoc/iap2/blob/master/iap2/control_session_message/wifi.py)、[extractor Wi-Fi CSM](https://github.com/HaToan/carplay-wifi-extractor/blob/main/example/iap2/control_session_message/wifi.py)。只应在获授权的测试设备上处理配件凭据，不要传播抓取日志中的真实网络信息。 |
| 交互方向与认证 | extractor client 源码发送 `StartIdentification`，读取配件 `IdentificationInformation`，再发送 `IdentificationAccepted`；认证响应未被校验就发送 `AuthenticationSucceeded`，之后才请求 Wi-Fi 配置。 | 主流程与 §6.2 的消息方向及“不能把成功消息当作已验证身份”吻合；但其 README 的 client 时序图把 Identification 方向画反，且 README 内部不同示意不完全一致。[extractor client flow](https://github.com/HaToan/carplay-wifi-extractor/blob/main/example/iap2/client/__main__.py)。 |
| session 参数 | wiomoc server 示例使用 control/EA session 10/11、version 1；extractor phone-role client 配置 1/2、version 2。 | 是实现/对端协商配置差异，不足以单独判为协议错误；支持本文“session ID 不可跨实现硬编码”的提醒。不能把任一仓库的数值泛化到所有车机。 |
| 协议覆盖 | 仓库重点是 RFCOMM/USB 上的 iAP2 Link、CSM、认证消息及 Wi-Fi 参数交换。 | 不能用它们验证 RTSP `/info`、pair-setup/verify、SETUP/RECORD、HID event、视频/音频帧格式；这些内容仍需看 CatPlay/DiPlay/CarDeck 对应代码或实测记录。 |

**结论：**协议核心（iAP2 Link/CSM、身份认证消息 ID、Wi-Fi 配置消息）与本文相符；不相符处主要是 extractor README 的示意/字段次序错误、不同实现的 session 配置，以及认证验收未完成。它们既不能推翻本文的 CarPlay 通用流程，也不能证明完整 CarPlay 互通。

## 7. AirPlay / RTSP：配对到会话建立
### 7.1 三种认证不能混写

- **Lockdown pairing**：USB 服务和用户信任状态。
- **iAP2 MFi exchange**：配件证书及 challenge/response。
- **AirPlay pair-setup / pair-verify / auth-setup**：AirPlay 层的长期身份、临时共享密钥及具体认证路径。

是否都出现、先后如何，依设备代际和实现分支变化；不能把某次完整记录写成所有设备必发的“标准包序列”。

### 7.2 pair-setup：M1 到 M6

DiPlay 响应方和 CarDeck 发起方可对照：

| 消息 | 发送端 → 接收端 / 返回 | 核心内容 |
|---|---|---|
| M1 | 发送端 POST `/pair-setup` | TLV8 state=1，方法 |
| M2 | 接收端响应 | state=2、SRP salt、服务端公开参数 |
| M3 | 发送端再次 POST | state=3、客户端公开参数、SRP proof |
| M4 | 接收端响应 | state=4、server proof；错误不应当成功 |
| M5 | 发送端再次 POST | state=5、加密长期身份、公钥及签名 |
| M6 | 接收端响应 | state=6、加密接收端身份、公钥及签名；持久化配对 |

DiPlay 使用 SRP-6a、HKDF-SHA512、Ed25519、ChaCha20-Poly1305；上述名称来自项目实现，不是从公共 PDF 推导。[PairSetup](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/PairSetup.kt#L1-L115)，[CarDeck 配对发起方](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/PairingClients.kt#L31-L115)。

### 7.3 pair-verify：M1 到 M4

1. M1：发送端交临时 X25519 公钥。
2. M2：接收端回临时公钥及加密的身份/Ed25519 签名。
3. 发送端由临时密钥生成 shared secret，验证接收端身份，再交 M3 的加密身份/签名。
4. 接收端检查保存的发送端长期公钥，验签后回 M4；按读/写方向派生控制密钥。
5. 响应发送后，后续控制数据升级为加密帧；方向和计数不能交换。

证据：[DiPlay PairVerify](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/PairVerify.kt#L30-L117)。CarDeck 中接收端签名结果被记录但不总是强制拒绝失败，因此不能以“有 Ed25519 代码”证明其严格验收身份：[CarDeck PairVerify 实现](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/PairingClients.kt#L166-L241)。

### 7.4 auth-setup 和兼容分支

DiPlay 有 `/auth-setup` 处理；一次仓库会话在 pair-verify 后发送它。**【与其他公开实现/握手记录的路径差异】**CatPlay 的发送启动器当前先试初始 SETUP，失败时才尝试配对升级；代码中有 auth-setup 路径但 Connected 默认调用处未启用。**这只是 CatPlay 对其目标 USB 车机的兼容策略，不是建议关闭安全机制，也不是所有 CarPlay 接收器允许明文。**
证据：[DiPlay 请求分派](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlaySession.kt#L538-L625)，[CatPlay SETUP 失败升级](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/carplay_tx/transmitter.rs#L306-L342)，[Connected 选择](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/carplay_tx/transmitter.rs#L526-L552)。

#### auth-setup 的二进制交互（DiPlay 所实现分支）

- 请求：1 字节 version=1，加 32 字节发送侧临时 X25519 公钥；不是 TLV8 的 pair-setup 消息。
- 接收侧：生成临时密钥，计算 shared secret；按具体认证类型签名两端公开参数或其摘要。
- MFi 响应：接收侧 32 字节临时公钥、4 字节证书长度、证书、4 字节签名长度、AES-128-CTR 密封的签名。
- BAA 分支另带中间证书数据；不能把不同证书类型压成相同响应布局。
- 发送侧还需校验身份与签名，不能仅因响应长度正确或 HTTP 200 就报告认证合格。

证据：[MfiSapAuthSetup，24–111 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/MfiSapAuthSetup.kt#L24-L111)。这与后续媒体的 ChaCha framing 不同；不同会话是否选用该分支要以实际请求和认证状态为准。

### 7.5 初始 SETUP、/info、event、RECORD

**初始 SETUP** 与 **带 streams 的 SETUP** 不同：

```text
发送端                          接收端
  SETUP（设备、时钟、feature） ──►
       ◄── timingPort、eventPort、keepAlivePort、enabledFeatures
  /info ─────────────────────────►
       ◄── displays、HID、audioFormats、尺寸/安全区等
  TCP connect(eventPort) ────────►   后续双向事件/命令
  modesChanged / 资源交互 ⇄          屏幕和音频资源归属
  SETUP(streams=[...]) ──────────►
       ◄── 各流实际端口和流 ID
  TCP 视频 / UDP 音频 ⇄
  RECORD ───────────────────────►   激活会话/资源，确切时机因实现而异
```

不能把示意图当严格唯一顺序：**有记录先 RECORD 后申请视频流；CarDeck 则先连接视频 dataPort 再 RECORD，音频随后建立。**

初始 SETUP 常见字段：`deviceID`、`model`、`sourceVersion`、`sessionUUID`、`timingPort`、`features`、`keepAliveLowPower`。接收端只启用提议与支持的交集。端口由 socket 实际绑定产生，不应假设全是 7000。

带 streams 的 SETUP 中，视频常有 `type`、`uuid`、`streamConnectionID`、`latencyMs`；音频再有 `audioType`、`audioFormat`、输入/端口字段；data 流再按 UUID 分业务。

证据：[DiPlay 初始及 streams SETUP](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlaySession.kt#L655-L757)，[CatPlay 初始 SETUP 与 info/event](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/carplay_tx/transmitter.rs#L352-L482)，[CarDeck 总管实际顺序](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L2639-L2824)。

## 8. 数据发送：视频、音频、麦克风、type 130

### 8.1 主屏 110 和仪表 111

发送侧：读 `/info` 显示 UUID 和尺寸 → 创建每条流的 connection ID → SETUP → 读取 dataPort → 连接该 TCP socket → 先交 codec config → 发送编码帧 → 保活、关键帧恢复、资源归还。

接收侧：监听协商端口 → 校验来源 → 累积完整帧头和载荷 → 解密 → 解析配置和 NAL → 解码到相应屏幕。

DiPlay 的屏幕帧头为 **128 字节**；offset 0 是小端 body 长度，offset 4 opcode，offset 8..15 是项目解释的时间值；opcode 1 配置、0 视频帧。帧数据通过 ChaCha 验证解密，header 用作 AAD，nonce 使用每流计数；NAL 的四字节大端长度前缀转换为 Annex B。**这一 TCP 包格式不是把视频一律放进 RTP。**

**【CatPlay 对照：此处没有观察到帧头长度差异】**CatPlay 自身的 `ScreenFrameHeader` 同样定义为 128 字节，并用相同的 body-size/opcode 起始布局。这里可以说两个检出实现一致，不能反推 Apple 规范已经完整公开；具体加密模式、flag 与统计字段仍要分别看 codec/session 配置。[CatPlay frame header](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/screen/screen_frame.rs#L98-L149)，[CatPlay codec](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/screen/screen_frame_codec.rs#L150-L175)。

证据：[DiPlay ScreenStream/ScreenCodec](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/ScreenStream.kt#L45-L205)，[CatPlay 发送视频 SETUP](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/carplay_tx/transmitter_impl.rs#L279-L357)，[CatPlay ScreenTransmitSession](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/screen/tx/screen_tx_session.rs)。

CarDeck 使用 MediaCodec H.264 编码、Surface 输入、codec config 和帧发送、关键帧请求；视频来自隐藏/虚拟显示，依赖已授权的 Shizuku shell 服务，不是普通 APK 随意抓取所有显示与注入输入。它当前没有证明原生 CarPlay 仪表 111 已实现。

证据：[CarDeck VideoSender](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/video/VideoSender.kt#L93-L162)，[编码取帧与发送](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/video/VideoSender.kt#L218-L430)，[隐藏显示源](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/capture/HiddenDisplaySource.kt#L27-L80)。

### 8.2 实时音频与输入麦克风

| 类型（所查实现） | 用途 | 不能误解为 |
|---:|---|---|
| 100 | main audio；按 audioType 区分媒体/电话/Siri 等 | 所有类型 100 都是同一首音乐 |
| 101 | alt audio | 仪表视频 |
| 102 | main high audio | 固定所有设备 AAC 的强制标准 |
| 103 | 可选缓冲音频 | 缓冲视频或另一屏幕 |

一个音频 type 可有多个用途，必须同时看 `audioType`、`audioFormat`、方向、输入标志和实际端口。PCM、AAC-LC、Opus 等是各项目能力与格式处理，最终以协商结果为准。

DiPlay 实时接收代码创建 data/control 两个 UDP socket。所查加密音频包为：12 字节 RTP header + 密封 payload/tag + 末尾 8 字节 nonce；AAD 使用 RTP header 的部分字段。RTP sequence 和 sample timestamp 用于接收统计及播放，不是视频帧序号。control socket 的当前代码主要接收包；不能因此声称该类已经完整实现每一种 RTCP 重传功能。

证据：[AudioStream，60–195 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AudioStream.kt#L60-L195)。

麦克风是**车机 → 手机角色**的音频，需单独采集、按协商编码与 input key 发送；不是把音频下行数据反过来写。DiPlay 用 audioType 和输入字段判断是否开启。CarDeck 音频 SETUP `input=false`，未实现通话/Siri 麦克风回传；RECORD_AUDIO 权限不等于该功能已完成。

证据：[DiPlay 麦克风判断](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/CarPlayMediaEngine.kt#L645-L706)，[CarDeck 下行音频协商](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L1635-L1770)。

### 8.3 加密与方向

控制帧和 data tunnel 使用小端长度前缀、认证密文和 tag；读写方向各有自己的 key/counter。DiPlay `ControlCipher` 并不是 TLS record：TLS 属于前面的 Lockdown 服务分支，不能与 AirPlay ChaCha framing 混称。

流 key 根据共享 secret、`DataStream-Salt` 加连接 ID 或 seed，以及 Input/Output label 经 HKDF-SHA512 派生。**屏幕、音频、iAP tunnel 的 key/nonce 状态不得混用**；发送/接收方向 label 的含义需按所在端解释，而不是机械把 Output 当本机发送。

证据：[ControlCipher](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/ControlCipher.kt#L1-L55)，[流密钥派生](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/CarPlayMediaEngine.kt#L665-L706)。本文不记录真实密钥、证书、口令或配对私钥。

#### 媒体时钟不是通用 UDP/123 NTP 服务

DiPlay 的 `NtpClock` 使用协商的 timingPort 收发项目格式的 32 字节 UDP 包；包含 originate、receive、transmit 时间字段，以请求发送和响应接收时刻估计偏移与往返延迟。不能仅因类名 NtpClock 就写成手机连接公共 NTP 服务器，或把时钟请求当音频采样数据。音频 RTP 时间戳还需按音频采样时钟解释，不是墙钟毫秒。

证据：[NtpClock 请求和响应](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/NtpClock.kt#L87-L155)，[字段偏移](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/NtpClock.kt#L187-L190)。

### 8.4 type 130 不等于单一 iAP 通道

先检查 `clientTypeUUID`、seed、controlType、stream ID、是否有 dataPort、是否要求 dedicated socket，再决定业务。

- iAP tunnel：承载 iAP 字节并进入运行期会话。
- LIVI 中普通/高优先级 vehicle state：车辆 accessory/characteristic 数据，不等于 iAP2 的电量消息。
- uiSync：显示与仪表选择同步，不是又一条地图视频。
- 视频设置、播放控制、overlay：视频播放业务；某些路径有 socket，某些只回 stream ID。
- 对未知 UUID 应按项目支持范围处理，不能假装已建立所有可能通道。

DiPlay iAP tunnel 在认证帧内再解析 32 字节 package header 的 `comm` 包，提取 iAP 载荷；发送回程也有命令桥接，不能从 TCP 上的一次 read 直接当作完整 CSM。

证据：[IapTunnel，170–222 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/IapTunnel.kt#L170-L222)，[LIVI UUID 分派](GitHub-CarPlay-Projects/LIVI/native/crates/livi-cp/src/stack/data_streams.rs#L8-L40)，[DiPlay type130 处理](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/CarPlayMediaEngine.kt#L379-L427)。

## 9. 输入、资源归属和结构化数据

### 9.1 输入和模式不是媒体帧

- `hidSendReport`：车机 → 发送端；传触摸坐标、按键、旋钮等报告。
- `hidSetInputMode`：输入模式设置；描述符/设备 ID 需匹配。
- `modesChanged/changeModes`：资源拥有者、临时借用、音频/屏幕占用状态；不是通知收到视频帧。
- `showUI`、viewArea 更新：请求界面/布局切换。
- `/feedback`、event、keepAlive、timing：健康状态、双向命令、保活和媒体时钟。

**【CatPlay实现范围】**CatPlay 的 `CarManager.flush_modes()` 明确将模式状态与 screen SETUP/TEARDOWN 对齐；其事件命令类型只覆盖源码枚举中的子集，未知命令会回 501，而不是自动忽略或通用转发。该边界描述的是 CatPlay 当前支持度，不代表 CarPlay 端没有其他命令。CarDeck 接收 HID 后，经描述符、TouchRouter/HidNavigation 和已授权 Shizuku 输入服务操作 Android 虚拟显示；接收一个 HID report 不代表 Android 已成功执行输入。

证据：[CatPlay 资源队列](GitHub-CarPlay-Projects/catplay/c2a/catplay_c2a/src/proxy_rpc/car_manager.rs#L266-L326)，[CarDeck 输入分派](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L2494-L2606)，[DiPlay HID 命令](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlaySession.kt#L348-L448)。

### 9.2 导航、车辆与 HUD

- iAP2 `0x5201` 路线、`0x5202` maneuver、`0x5204` 车道等是结构化导航，可与仪表 111 视频并存。
- `0xA100/0xA101` 等车辆更新属于项目支持的特定消息；真实数据依权限和车厂属性。
- 定位消息可承载 NMEA，车速/挡位是否发出取决于手机请求及项目能力。
- HUD 输出需车厂导航接口，不一定有 CarPlay HUD 视频；导航数据、仪表帧、厂商 HUD 接口是三项独立验收。
- 发送器只实现视频和触摸，不意味着已实现导航元数据、通话、EV 路线或 Ultra。

参见 [前篇车辆与导航分析](CarPlay功能与通道分析.md)，[DiPlay 车厂功能与验证边界](DiPlay/docs/BYD_NAVIGATION.md)，[LIVI 路线结构](GitHub-CarPlay-Projects/LIVI/native/crates/iap2-csm/src/messages/route_guidance.rs)。

## 10. CatPlay 双角色如何代理数据

**【CatPlay特有的适配器架构，不等于 Apple 原生 iPhone 栈】**CatPlay 的发送器不是只用来“把 Android 画面发过去”。其生产适配器可以接 iPhone，代理到已有车机：

```text
iPhone 视频/控制
  → CatPlay RX 解密、会话回调
  → ScreenChannel / Modes / Command / SetupAudio 等内部消息
  → CarManager / Overlay / AudioProxy
  → CatPlay TX 对车机重新 SETUP、按车机端口发送
```

`dispatch_tx_op()` 接收 `ScreenChannel`、`Modes`、`Command`、`SetupAudio`；`AudioProxyUtil` 按方向和 codec 配置建立音频发送/录音代理。不能描述为完全透明的原始 TCP 转发，也不能假设两边共享端口、密钥或同一资源状态。

证据：[内部代理操作](GitHub-CarPlay-Projects/catplay/c2a/catplay_c2a/src/proxy_rpc/car_manager.rs#L336-L375)，[音频代理](GitHub-CarPlay-Projects/catplay/c2a/catplay_c2a/src/audiov2/audio_proxy.rs#L16-L70)。

重要边界：CatPlay phone-role CSM 的某些现代启动分支仍有 TODO，实际 sender gadget 还有 Bonjour 邀请触发路径；不能因为能发视频就写成所有现代无线/仪表/Ultra 协议都完成。当前所查 CatPlay 枚举 111/103 有注释项，也不证明已启用副屏/缓冲流。

## 11. 用现有握手记录纠正“理想顺序”

证据来自 [xcertplay handshake-wireless-cluster.txt](xcertplay/common/src/test/resources/handshake-wireless-cluster.txt)。这是仓库记录而非本机抓包；以下只列协议名称和行号，不复制敏感认证材料。

| 记录中的顺序 | 行号 | 说明 |
|---|---:|---|
| RFCOMM 识别 1D00 → 1D01 → 1D02 | 29–31 | 手机请求配件身份 |
| AA00 → AA01 → AA02 → AA03 → AA05 | 34–43 | 蓝牙阶段 MFi 消息 |
| 5702 → 5703，4E0D，4E0E，再发 5703 | 53–62 | Wi-Fi 配置和传输状态 |
| 4300 → 4301 | 63–66 | 启动端点交付 |
| 三次 `/pair-setup` | 75、86、88 | M1/M3/M5 请求 |
| 两次 `/pair-verify` | 93、95 | M1/M3 请求 |
| `/auth-setup` | 98 | 本次记录出现，不代表所有实现必发 |
| 初始 SETUP → /info | 100–110 | 能力和 event/timing 等 |
| RECORD | 112 | **发生在屏幕流 SETUP 之前** |
| type130 iAP SETUP | 115–121 | 独立运行期数据通道 |
| modesChanged | 125–130 | 资源交互 |
| 仪表 111 SETUP | 131–135 | 本次先建立仪表流 |
| showUI、disableBluetooth | 137–139 | 仪表 UI 与交接请求 |
| 主屏 110 SETUP | 141–146 | 不可把此顺序推广为“总是主屏先” |
| 双屏 codec config / 首帧 | 149–153 | 显示流开始送数据 |
| tunnel 再次识别与 AA00..AA05 | 151–167 | **与首帧交错发生，不是所有认证结束才开始全部视频** |

从记录能证实同一次运行出现多阶段/并行交互，却不能证实当前 HEAD 在所有设备的互通，更不能由两条首帧推断音频和 HUD 正常。

## 12. 发送端代码阅读顺序与原创伪代码

### 12.1 CarDeck

```text
SessionController
  选择车机 profile、取得授权
  建立 RFCOMM / 接受回连
  Iap2LinkEngine 协商
  Iap2SenderSession：识别、认证消息、无线信息交换
  加入车机 Wi-Fi，并绑定正确 Network
  发布 ctrl / 处理邀请 / 确定 AirPlay 地址
  AirPlayClient.pair / 初始 SETUP / info
  打开 event，处理 HID 和资源状态
  主屏 SETUP → 连接 video dataPort → RECORD
  VideoSender：MediaCodec config、关键帧、后续帧
  可选 AudioSender：协商、捕获、编码、UDP
  保活、feedback、恢复、关闭
```

重点入口：[Iap2SenderSession](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L199-L330)，[AirPlayClient 主屏 SETUP/RECORD](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L1973-L2081)。与作者旧注释冲突时，以当前调用顺序为准。作者曾记录特定车型成功，但部分后续文档还有断链、黑屏和音频捕获问题；没有以本次静态阅读替代实车验收。

### 12.2 CatPlay

**【本节边界】**这里的“CatPlay 发送端”指适配器面向原车的一端，不是把 CatPlay 等同于 Apple iPhone 的原生 CarPlay transmitter。流程和前述通用层次的差别已在 §3.1 汇总：认证验收为测试实现、配对启动顺序是 CatPlay 特定兼容分支、现代流与事件命令只覆盖部分能力。以下仅描述当前代码路径，不构成 Apple 协议符合性结论。

```text
CarPlayUsbClientGadget
  有 USB 网络及服务状态
  发布 ctrl、收邀请、发现目标
  AirPlayTransmitterBootstrapSession.connect
    建控制 TCP
    初始 SETUP；兼容错误分支可能进入配对升级
    info → timing/event/keepAlive
  CarManager 对齐资源状态
  AirPlayTransmitterImpl.do_setup_video
    descriptor → SETUP → dataPort → ScreenTransmitSession
  audio SETUP → RtpReceiver.finish_tx（类名仍需看 TX 方法）
  命令代理、媒体代理、feedback
  TEARDOWN → 按所有权释放资源
```

证据：[CatPlay video/audio transmitter](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/carplay_tx/transmitter_impl.rs#L173-L357)。不要仅因类叫 `RtpReceiver` 就忽略其 `new_tx/finish_tx` 发送路径。

### 12.3 carlife-to-carplay：可用于对照的另一发送器

它不是只显示 CarPlay 风格 UI：实际 `AirPlaySender.start()` 连接车机、执行配对、初始 SETUP、/info、type110 SETUP、连接 video dataPort 并发送 RECORD。应用的 `AirPlayLink` 在该版本接入 `/auth-setup` 回调；该次序与前面 xcertplay 记录中的 pair-verify 后 auth-setup 不同，不应强行写成统一顺序。

```text
PhoneBootstrap.begin → 1D00 / 1D01 / 1D02
  → 收配件证书、验证/绑定身份
  → AA02 challenge / AA03 response / 验证 / AA05
  → 取得无线端点
AirPlayLink → AirPlaySender
  → /auth-setup 回调、PhonePairing、控制密钥
  → 初始 SETUP、/info、音频/显示选择
  → type110 SETUP、video TCP、RECORD
  → iAP 控制承载协商、媒体输出与资源状态
```

它的控制承载选择不是无条件 fallback：`SenderNegotiation` 分 dedicated Wi-Fi socket、命令承载与已验证蓝牙；不能把返回 200 或缺失 130 当作自动认证成功。`PhoneBootstrap` 同时保留多轮历史注释和 profile 分支，以当前 `begin()` 调用为准。所查代码也有认证验收与绑定蓝牙身份的机制，但这仍不等于 Apple 认证或所有车机支持。

证据：[AirPlaySender.start](GitHub-CarPlay-Projects/carlife-to-carplay/core-airplay/src/main/java/com/carplay/sender/AirPlaySender.kt#L444-L484)，[视频 SETUP 与连接](GitHub-CarPlay-Projects/carlife-to-carplay/core-airplay/src/main/java/com/carplay/sender/AirPlaySender.kt#L913-L964)，[应用 auth-setup 接入](GitHub-CarPlay-Projects/carlife-to-carplay/app/src/main/java/com/carlink/cast/AirPlayLink.kt#L199-L213)，[PhoneBootstrap](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/controller/PhoneBootstrap.kt#L296-L440)，[控制承载选择](GitHub-CarPlay-Projects/carlife-to-carplay/core-airplay/src/main/java/com/carplay/sender/SenderNegotiation.kt#L60-L78)。

边界：仓库已有 USB host/真实 iPhone 控制组件，但不能作为 Android USB phone-role/gadget 发送已完成的证据。音频有真实协商和包发送；作者最新变更记录仍涉及断链、CSM=0、音频资源丢失，长期稳定参考不能当作当前应用实车验证通过。参见 [README](GitHub-CarPlay-Projects/carlife-to-carplay/README.md#L77-L117)、[CHANGELOG](GitHub-CarPlay-Projects/carlife-to-carplay/CHANGELOG.md#L8-L65)。

### 12.4 排除误匹配：carlife-unified

该仓库有手机/车机端 TCP 和媒体代码，但输出主要为 **Baidu CarLife** 六通道，不是 Apple iAP2/AirPlay；CarPlay-style Dashboard 仅指界面风格。其 localhost 测试中双方都是自有 Dart 类，也不是 iPhone 对原厂车机实测。下载保留以供协议区分，不用它证明 CarPlay sender 兼容。

证据：[仓库定位](GitHub-CarPlay-Projects/carlife-unified/README.md#L1-L6)，[CarLife TCP 承载](GitHub-CarPlay-Projects/carlife-unified/packages/carlife_protocol/lib/src/carlife_link.dart#L28-L68)，[localhost 测试](GitHub-CarPlay-Projects/carlife-unified/packages/carlife_protocol/test/carlife_protocol_test.dart#L76-L151)。

