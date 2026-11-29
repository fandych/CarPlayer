# CarPlay 发送端与 USB / 无线协议深度分析（分册 03）

[返回目录](CarPlay发送端与USB无线协议深度分析.md) · [上一册](CarPlay发送端与USB无线协议深度分析-分册02.md)

### 12.5 CarDeck 发送端 ↔ DiPlay/xcertplay 接收端：逐层互通差异

本节只比较所查源码中的 CarDeck 手机/发送端与 DiPlay/xcertplay 接收端实现；它不是 Apple 规范的完整定义，也没有本轮真实 iPhone/车机互通测试。结论按“线格式不兼容”“条件分支不兼容”“功能未覆盖”和“安全验收差异”区分，避免把安全弱点误称为协议字段不同。

| 层/功能 | 核对结果 | 判断及影响 |
|---|---|---|
| iAP2 Link/CSM 与无线配置 | 双方都实现 Identification、`0xAA00..05` MFi 消息及 Wi-Fi 配置应答相关消息；源码所查的 `0x5702→0x5703`、`0x4300→0x4301` 方向和基本往返对应。CarDeck 处理能力清单、可选 EA/HID 和 `0x4E0D/0x4E0E` 无线状态；DiPlay 有其接收处理。 | **目前没有确认到这些共同消息的线格式冲突。** 两边能力子集、状态机先决条件并不相同；不能据此声称所有 CSM 能力都互通。证据：[CarDeck IAP2 sender](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L199-L235)，[DiPlay wireless control](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WirelessControlClient.kt#L1-L220)。 |
| iAP2 MFi 认证验收 | 消息 ID/顺序可对应：接收端交证书、响应 challenge，发送端最终给 `0xAA05/0xAA04`。CarDeck 会跳过证书/响应签名的严格验收，某些失败/超时分支仍继续；DiPlay 提供真实 MFi responder 接口并等待手机侧认证结果。 | **不是 CSM 编码差异，而是安全验收不等价。** 与 CarDeck 对接成功不代表对端身份已被 CarDeck 密码学验证；也不能将 CarDeck 的成功状态当作真实 Apple 验证通过。[CarDeck MFi 分支](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L598-L681)，[DiPlay MFi responder](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L19-L76)。 |
| Pair-Setup / Pair-Verify | TLV 状态序列及 SRP、X25519、Ed25519、HKDF、ChaCha 构造整体对应；配对后双方控制密钥按 Read/Write 方向派生。 | **已配对主路径未见确定的 wire-format 冲突。** 但 CarDeck 对接收端签名失败主要记录而非一律拒绝；DiPlay 对其配对身份执行验签/状态校验。这是认证强度差异，不是密码算法名称或 TLV 字段差异。未经可信身份绑定仍可能被中间人或错误身份接受。[CarDeck pairing](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/PairingClients.kt#L31-L241)，[DiPlay PairSetup](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/PairSetup.kt#L1-L115)，[DiPlay PairVerify](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/PairVerify.kt#L30-L117)。 |
| 加密 RTSP 控制帧 | 两边都是 `[u16LE 长度作 AAD][密文][16B tag]`、ChaCha20-Poly1305、按方向独立递增 nonce。CarDeck 每片明文上限 1422B，DiPlay 当前 encrypt 上限为 `0x4000`；双方解码器按帧长重组，CarDeck 解码端没有 1422B 上限。 | **分片大小策略不同，但不构成已确认的互通失败。** 一方拆成较小帧、另一方仍逐帧解析；未发现接收端要求发送端必须使用同一固定片长。[CarDeck ControlCipher](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/ControlCipher.kt#L1-L72)，[DiPlay ControlCipher](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/ControlCipher.kt#L1-L55)。 |
| RTSP `/info`、初始/媒体 SETUP、RECORD | CarDeck 通过 `/info` 读取能力，发送初始 SETUP 和 type 110 主屏 SETUP；DiPlay 对应路由 `/info`、SETUP、RECORD，并按 stream plist 配置资源。音频 type/format、显示 UUID、事件端口等依赖协商参数。 | **现有源码没有显示固定的路径/头部线格式冲突。** 必须使用对端实际声明的 feature、display UUID、音频 format/latency；能力不相交或字段缺失时会拒绝/不开流，是协商结果而非必然协议不兼容。[CarDeck SETUP](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L645-L810)，[CarDeck stream SETUP](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L1625-L1755)，[DiPlay RTSP 路由](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlaySession.kt#L538-L625)，[DiPlay SETUP/媒体分派](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlaySession.kt#L650-L740)。 |
| 配对后主屏视频 | 两边对 128B 头、u32LE body 长度、opcode 0 视频帧/opcode 1 配置、ChaCha20-Poly1305、完整头作 AAD、逐帧 nonce 计数的处理相符；key 都依赖配对共享秘密和 DataStream 输出密钥派生。 | **配对有效且 streamConnectionID/密钥参数一致时，源码格式兼容。** 这是静态源码对照，不等于实际视频已验证。[CarDeck 视频发送](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/video/VideoSender.kt#L1-L180)，[CarDeck DataStream key](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L1970-L2055)，[DiPlay ScreenStream](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/ScreenStream.kt#L1-L135)，[DiPlay output key](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/CarPlayMediaEngine.kt#L620-L672)。 |
| 未配对视频/事件兼容路径 | CarDeck 明确有 `et=NONE` 未配对会话：视频发送端可走 AES-CTR、无 ChaCha tag；事件 TCP 通道也可退回明文。DiPlay 屏幕流只接受 ChaCha 帧，输出 key 在缺少 `sharedSecret` 时为 null；事件 accept 在 Pair-Verify shared secret 缺失时关闭 socket，并会关闭会话。 | **确定的条件性不兼容（高置信度）：CarDeck 未配对 fallback ≠ DiPlay 接收能力。** 若 CarDeck 选择 `sessionKey=null`，主屏 AES-CTR 帧无法由 DiPlay `ScreenStream` 解密；事件明文也不会被 DiPlay 接受。要走当前 DiPlay 路径，需先成功配对/Pair-Verify，再使用双方 ChaCha 密钥；这不是建议绕过认证的理由。[CarDeck AES/ChaCha 分支](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/video/VideoSender.kt#L1-L180)，[CarDeck 未配对事件逻辑](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L2084-L2125)，[DiPlay 必须有共享密钥的事件处理](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlaySession.kt#L880-L930)，[DiPlay 的输出 key 缺省行为](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/CarPlayMediaEngine.kt#L620-L672)。 |
| 配对后音频 RTP | 两端都采用 12B RTP header、timestamp+SSRC 作为 AAD、ChaCha20-Poly1305 密文/tag、尾部 8B nonce；CarDeck 针对 LPCM 转成大端 s16、AAC 保持字节流，DiPlay 收到后还原为 RTP 交给解码/播放管线。两端都由协商的 type、audioFormat、audioType 决定 codec。 | **RTP 加密封装源码对得上；codec 互通只对双方协商交集成立。** 当前不能把 CarDeck 可选 AAC/PCM 全部概括成 DiPlay 所有设备配置均支持，需按 `/info` 的 `audioFormats` 和实际 SETUP 响应选共同格式。[CarDeck audio RTP](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/audio/AudioSender.kt#L553-L600)，[DiPlay AudioStream](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AudioStream.kt#L1-L160)，[DiPlay codec parsing](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AudioStream.kt#L222-L262)，[CarDeck audio negotiation](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L1821-L1935)。 |
| 音频同步/控制 UDP | CarDeck 若收到非零 `controlPort`，会周期发送 `AudioSyncPacket` 建立 RTP↔NTP 时间锚点。DiPlay `AudioStream.runControl()` 只从控制 socket 读取并丢弃数据，没有解析该同步包。 | **功能未覆盖，非基础 RTP 密文格式冲突。** DiPlay 当前播放路径可能依靠到包时间及其他 timing/feedback 机制继续播放；CarDeck 发出的该同步语义不会在此类中生效，长时间同步/漂移效果需实测，不能仅凭源码断言必然无声。[CarDeck AudioSync 发送](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/audio/AudioSender.kt#L34-L62)，[CarDeck controlPort 定时发送](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/audio/AudioSender.kt#L360-L404)，[DiPlay control datagram handling](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AudioStream.kt#L55-L165)。 |
| HID/触摸等事件通道 | 配对后双方 Events HKDF 方向标签相反使用、实际读写方向对应；DiPlay 接收加密 RTSP 事件并回 200，CarDeck 能连接 eventPort、解密并把车机命令交给回调。 | **配对后 framing/key 方向表面相符。** 命令 plist 类型、HID UUID/报告格式、具体命令覆盖范围仍需逐命令核对；源码支持事件 TCP 不代表所有触摸/旋钮/语音事件均已实现。[CarDeck event channel](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L2084-L2160)，[DiPlay event accept/read](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlaySession.kt#L849-L963)，[DiPlay command APIs](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlaySession.kt#L302-L430)。 |
| `/auth-setup` | DiPlay 有 MFi-SAP `/auth-setup` responder；本次查到的 CarDeck RTSP 请求路径没有对应客户端调用。 | **本轮没有相同交易可比较，不判定为冲突。** 若目标接收端明确要求该交换，而 CarDeck 未发起，则该特定配置可能无法完成；是否必需取决于设备/配对路径。[DiPlay auth-setup 路由](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlaySession.kt#L576-L585)，[DiPlay MFi-SAP handler](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/MfiSapAuthSetup.kt#L1-L150)。 |

**关键结论：**在已配对分支，主屏帧、加密控制帧、音频 RTP 与事件密钥的线格式总体对得上；目前最明确的线级差异发生在 CarDeck 允许的“未配对 AES-CTR/明文事件”分支，DiPlay 只接收配对加密格式，因此不能互通。另有两个非线格式问题：CarDeck 的身份验收弱于应有的安全校验；CarDeck 音频同步 UDP 包在 DiPlay 的当前 AudioStream 控制 socket 中被丢弃。以上均为源码静态对照，尚未做两仓库联机测试。

## 13. 尚不能声称完成的协议覆盖

1. Apple iOS 的完整原生发送代码、全部受限 MFi/CarPlay 消息和所有参数含义。
2. iPhone Wi-Fi 驱动层/P2P 关联和 USB host controller 逐事务行为。
3. 所有车机代际的固定包顺序、所有流编号、所有 cipher 与 DRM。
4. CarDeck 的 USB、仪表 111、麦克风/通话完整能力；其身份验收省略不能当作官方实现。
5. Ultra 完整车辆安全控制、多屏能力和真实执行器集成。
6. 停车视频的受保护内容和 FairPlay 授权，以及任何绕过行车限制的方案。
7. 未随仓库下载的原始真车日志、未运行的测试，不能作为“本次验证通过”。

## 14. 工程验证建议与本次验证记录

每条会话日志至少记录：角色、transport、阶段、RTSP CSeq、stream type、UUID、stream/connection ID、方向、实际端口、首包/首帧、错误类型。日志不记录密钥、口令、认证载荷和个人身份。

**验收点分别设置：**

- USB：权限、重新枚举、USBMUX 版本、Lockdown 服务、NCM 双向包、AirPlay TCP。
- 无线：蓝牙真实字节、iAP2 writable、认证消息、SSID 交付、Wi-Fi IP 可达、邀请、首个 TCP。
- 会话：pairing 结果、初始 SETUP、能力交集、event/timing、资源拥有者。
- 视频：每条流 SETUP、端口连接、codec config、关键帧、解码/呈现。
- 音频：用途与格式、UDP 首包、解密、播放路由、输入回程。
- 运行期：iAP tunnel 真正可用、交接条件、结构化导航、车厂接口独立验证。
- 关闭：局部 TEARDOWN 与完整会话关闭不同；释放 listener、队列、counter、媒体设备和本轮持有资源。

本次验证采用源码引用校验和仓库记录顺序检查；当前所选验证环境只有已确认的 Java 工具，未配置用于本次工程构建的 Android SDK/Kotlin/Rust，因此**不报告任何 Android/Rust 单测、编译、实车或密码学互通测试通过**。

静态核验结果：

- 90 个本地文件引用存在；84 处源码行号范围有效，无缺失文件或越界行号。
- 4 个重点发送端/双角色仓库的 HEAD 与本文记录一致。
- 现有 fixture 的三次 pair-setup、两次 pair-verify 请求数量核对通过。
- fixture 中 RECORD 在主屏/仪表 SETUP 之前，且仪表 SETUP 在主屏之前。
- fixture 的双屏首帧（152、153 行）早于 tunnel 的认证完成（166 行），支持并发/交错结论。
- 130、111、110 的 SETUP 响应均分别出现 dataPort。
- 核对源码中的 iAP2 link 标记/flags、128 字节视频头与 opcode、RTSP 方法以及 CatPlay USB role-switch 状态名称。

核验脚本和结构化结果保存在会话附件目录中的 `validate_protocol_report.py`、`protocol_validation.json`。这只证明文档引用和已有记录一致，**不是重新播放协议、执行项目单元测试或验证车机互通**。

可复核的现有项目测试入口（本次未执行）：`carlife-to-carplay` 的 `PhoneBluetoothHandshakeTest`、`AirPlaySenderFlowTest`、`SenderProtocolTest`；依赖及 SDK 完备后可分别运行 `:core-iap2:testDebugUnitTest` 和 `:core-airplay:testDebugUnitTest` 的对应 test selectors。测试中的本地模拟车机与真实原车不等价。
