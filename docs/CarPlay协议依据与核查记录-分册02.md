# CarPlay 协议依据与核查记录（分册 02）

[返回目录](CarPlay协议依据与核查记录.md) · [上一册](CarPlay协议依据与核查记录-分册01.md)

### 原第 8 章相关备注

在不同实现中可见 `deviceID`、`model`、`sourceVersion`、`sessionUUID`、`timingPort`、`features`、低功耗保活参数等。字段缺省、类型和编码需按 plist schema 解码。`protocolVersion` 若在某实现的 `/info` schema 中出现，只能解释为该 schema 的字段；`sourceVersion` 通常是发送端软件/SDK 信息。二者都不等于一个已证实的全局 CarPlay 版本协商号。

| `type` 字符串 | 常见方向/动作（实现观察） | 处理边界 |
|---|---|---|
| `changeModes` | 配件请求 app/resource mode 变化 | 更新资源仲裁，不等于媒体流已建立 |
| `modesChanged` | 发送端通知资源/app state 快照变化 | 只按模式状态处理；不要自动重连全部流 |
| `hidSendReport` | 发送 HID report | 依 HID UUID/descriptor/report ID 解码 |
| `hidSetInputMode` | 更新 HID 输入模式 | 枚举只在该字段空间有效 |
| `requestSiri` | 请求 Siri 预热、按下或释放动作 | Siri 控制信号与麦克风音频分开处理 |
| `setNightMode` | 配件通知夜间模式，`params.nightMode` 为 Boolean | 所查发送端没有专用 UI 处理分支；响应不等于主题已应用 |
| `requestUI` | 请求显示某 UI/URL（实现中可选） | 校验 profile/显示目标，不推断独立流 |
| `forceKeyFrame` | 请求关键帧 | 不代表 codec 切换 |
| `mediaControl` 等 | 媒体控制动作 | 依 plist params 和会话能力，不与 iAP2 ID 混用 |

下表的请求构造属于 **[单实现静态观察]**，兼容性描述属于 **[实现注释]**；不是 Apple 对所有设备的通用强制头清单。尤其 `X-Apple-HKP` 与 `X-Apple-PD` 的要求来自特定配对实现及其对特定车机的兼容描述，不能泛化成所有 RTSP 请求都要加。

| 请求 | `Content-Type` / body | 额外 Header | 发送端观察到的处理要点 |
|---|---|---|---|
| `POST /pair-setup` | `application/pairing+tlv8`；body 为 TLV8 | `X-Apple-HKP: 2` | 该发送端代码明确添加；实现注释记录：特定车机曾对使用默认 `application/octet-stream` 且缺少配对专用头的请求返回 `403`；该观察不能单独归因于某一个头 |
| `POST /pair-verify` | `application/pairing+tlv8`；body 为 TLV8 | `X-Apple-HKP: 2`、`X-Apple-PD: 1` | `X-Apple-PD: 1` 只在 pair-verify 分支添加；不能挪到 pair-setup 或全部 RTSP 请求 |
| `GET /info`（控制连接） | `application/x-apple-binary-plist`；body 是编码后的空 plist dictionary，不是零字节 | 无专用头 | 该实现注释记录：特定旧固件对空 body 或错误 Content-Type 可返回 400/455 |
| 独立短连接 `GET /info` 探测 | `application/x-apple-binary-plist`；空 plist dictionary | 使用该短连接自己的 `CSeq: 1`；同时有 `User-Agent` | 该路径不共享已建立控制连接的 CSeq；探测结果不取代会话内协商 |
| 初始 `SETUP /setup`、媒体/数据 `SETUP /`、`RECORD /` | `application/x-apple-binary-plist`；body 为 binary plist | 无额外认证头 | path 与 body schema 都应按对应方法/设备 profile；不能因都叫 SETUP 就复用同一 body |
| 控制连接 `POST /command`（例如 `modesChanged`；特定会话路径也可能用其承载 `iAPSendMessage`） | `application/x-apple-binary-plist`；body 为 binary plist | 无专用头 | 使用通用构造器；命令内容在 plist `type`/`params`，不是自定义 RTSP header |
| `POST /feedback` | 此发送端当前通过通用默认值发送 `application/octet-stream`，body 长度 `0` | 无专用头 | 这是具体实现写法，不足以证明所有接收端都要求此 Content-Type |
| `GET_PARAMETER` / `SET_PARAMETER` 音量 | `text/parameters`；body 如 `volume` 或 `volume: <dB>` | 无专用头 | 参数文本 body 与 plist、TLV8 不同 |
| 独立 Event socket 上 `POST /command` | `application/x-apple-binary-plist`；body 为 binary plist | 手工构造 `CSeq`、`Content-Length`；此发送路径未写 `User-Agent` | 它绕过控制连接通用请求方法；勿把某一路径的完整头集合误当全局强制模板 |

所查两套接收配对路由根据路径进入 handler，直接将请求 body 交给 TLV 处理；这些路由没有显式检查 `X-Apple-HKP` 或 `X-Apple-PD`。因此发送端确实添加这两个 Header，不等于这些接收 handler 把它们作为强制条件，更不等于全部真实车机具有同一要求。特定车机 `403` 的描述仍归为实现注释，未在本次重现。

### 原第 9 章相关备注

**结论 [多实现静态观察]：** 在所检查的实现中，主屏与副屏显示流是独立协商对象；Dock、Dashboard 等 UI 区域没有各自对应的必需视频流。Apple 公开配件设计指南不提供完整显示流目录。

#### 9.2 流类型索引（实现观察，不是完整官方码表）

| Stream type | 多实现中常见含义 | 必须同时检查 |
|---:|---|---|
| 96 | 兼容/旧式音频 | legacy audio 描述、格式及方向 |
| 100 | 主实时音频 | `audioType`、`audioFormat`、`input`、数据/控制端口 |
| 101 | 另一音频用途/资源 | 实际协商的方向与音频类型 |
| 102 | 高质量主音频 | 实际 codec 与采样参数，不只看编号 |
| 103 | 可选缓冲音频 | 是否声明/启用 buffered-audio 控制能力 |
| 104–109 | 较新/可选音频及冗余变体 | profile 与能力交集；仅看数值不足以解释方向 |
| 110 | 主屏显示 | display UUID、连接 ID、codec config、动态 dataPort |
| 111 | 可选第二显示/仪表类显示 | 独立显示 UUID、SETUP、dataPort 与显示能力 |
| 130 | 数据流 | `clientTypeUUID`、profile、stream ID 与专用端口/密钥 |

表中数值及业务来自多个实现中的类型声明/handler [多实现静态观察]，不构成 Apple 完整公开定义。尤其 `type=130` 不是单一业务：iAP2 中继、车辆数据、UI 同步、视频控制等路径可能依 `clientTypeUUID` 或 profile 区分。

### 原第 10 章相关备注

#### 10.1 屏幕视频（实现观察）

所查接收实现采用 **128-byte header**：offset 0 的 `u32 LE` body 长度、offset 4 的 opcode、后续字段含时间信息；opcode 0 表示视频帧，opcode 1 表示 codec config。所查已配对分支对视频帧使用 ChaCha20-Poly1305，header 作为 AAD，按连接维护 frame counter；配置帧可包含 `avcC`（H.264）或 `hvcC`（H.265）记录。

**NAL 长度宽度存在已确认的实现差异：**一套接收代码从 `avcC[4]` 或 `hvcC[21]` 的低两位计算 `lengthSizeMinusOne + 1`，支持该路径的 1/2/4 字节长度并拒绝保留值 3；另一套接收转换函数固定按 4-byte big-endian 读取。所查发送端写入 `avcC` 的长度宽度为 4，并实际写出四字节 NAL 长度。因此该发送路径与固定四字节接收路径在长度宽度上对齐，但不能推广为所有视频配置都固定四字节，也不能仅凭这点宣称完整视频互通已验证。

**边界：**128-byte header/opcode/AEAD 细节是代码实现观察，不是 Apple 公开配件指南中的通用规范；没有证据支持把所有 CarPlay 视频都描述成 RTP。视频 TCP socket、RTSP control socket 与 type 130 socket是不同连接。

- `type` 是流用途编号；`audioType` 表示具体音频业务/用途；`audioFormat` 通常是位掩码或 profile 值。三者不能互换。
- 公开实现中的格式能力可含 PCM 多采样率/位深、AAC-LC、AAC-ELD、Opus、ALAC 等；枚举中出现某 codec 不代表当前实现能编码/解码它，也不代表对端接受。
- 实际使用格式需结合 `/info` 能力、SETUP 中的 `audioFormat`、采样参数、通道数、输入标志及最终响应。不能将 CarPlay 说成固定 AAC 或所有音频流一种格式。
- 实时音频常见 UDP/RTP 承载；实现可另开 control/timing socket。RTP sequence/timestamp、RTSP CSeq、iAP2 sequence 互不相同。
- 音乐/导航/提示音/电话下行一般是手机 → 车机；麦克风上行是车机 → 手机。Siri 的按钮/动作命令与麦克风音频数据需分离处理。
- buffered audio 与低延时 RTP audio 是不同用途；`SET...`/anchor/flush 等控制方法仅在对应能力启用时处理。

##### 10.2.1 已核查的音频格式位

两套接收格式映射中，下列 PCM/AAC-LC/Opus 值对齐 [多实现静态观察]；这些是所查映射，不是完整官方格式表或对所有 decoder 的能力保证。

| 格式位 | 所查映射 |
|---|---|
| `0x4 / 0x8` | PCM 8 kHz，mono / stereo |
| `0x10 / 0x20` | PCM 16 kHz，mono / stereo |
| `0x40 / 0x80` | PCM 24 kHz，mono / stereo |
| `0x100 / 0x200` | PCM 32 kHz，mono / stereo |
| `0x400 / 0x800` | PCM 44.1 kHz，mono / stereo |
| `0x4000 / 0x8000` | PCM 48 kHz，mono / stereo |
| `0x400000 / 0x800000` | AAC-LC 44.1 / 48 kHz，stereo |
| `0x10000000 / 0x20000000 / 0x40000000` | Opus 16 / 24 / 48 kHz 的格式/时钟档位；所查解码映射可使用 48 kHz 输出 |

能力集合可使用位 OR；选定流的格式仍应结合 SETUP 与具体 schema 判断。一套接收映射额外包含 AAC-ELD 分支，另一套没有该分支；遇到未知格式时，两者还存在回退到 PCM 44.1 kHz stereo 的代码。这种默认映射不是未知 codec 被支持的证据，不能据此声称所有广告格式均能实际播放。

##### 10.2.2 所查实时音频 AEAD 与控制处理

两套接收路径均按 `RTP header[12] | ciphertext | tag[16] | nonceSuffix[8]` 拆包；AEAD 的 AAD 是 RTP header 的字节 **4–11（timestamp + SSRC）**，nonce 是四字节零与尾部八字节 suffix 拼接。所查发送端也使用这一 AAD/布局；因此此前对 AAD 的笼统描述可在这些路径中具体化，但不能推广到其它兼容分支。

两套接收音频 `controlPort` 循环仅接收并丢弃数据，未显示解析/处理完整重传控制的路径；不能因端口存在就认定 `0xD5/0xD6` 重传已经实现。Timing 的专用请求/响应在另一 UDP handler 中处理。

Timing port 用于会话媒体时钟同步，不等同于媒体 RTP 负载或互联网 UDP/123 公共 NTP 服务。所查两套 Timing handler 实际处理类型字节 `210/211`（`0xD2/0xD3`）的 32 字节请求/响应：offset 8/16/24 是 NTP 风格 originate/receive/transmit 时间字段，响应回显请求的 transmit 值作为 originate，并据此估算时钟偏移与 RTT。

这不是通用 48 字节 NTP 报文；RTP 音频 timestamp 使用采样时钟域，也不能直接当墙钟毫秒。`212–214` 的完整 time-announce/重传行为不能从该 Timing handler 推导，所查音频 control 循环也没有实现完整对应处理。应按当前端口、profile 与已实现 handler 解码。

对 tunnel 还要区分外层 TCP、加密长度帧、内部 package header、iAP2 Link 与 CSM。所查 iAP2 tunnel 为 `length:u16LE | AEAD ciphertext/tag`，内层有 32 字节 package header，offset 0 为 u32BE 总长，offset 16 的 `comm` 表示该 iAP2 载荷分支。一次 TCP read 不能直接当作一条 CSM。

两套所查接收 adapter 的实际分工是：**手机 → 车机的 iAP2 link bytes 从 type 130 TCP 读取；车机 → 手机的 bytes 经 Event `/command` 的 `iAPSendMessage` 发送。**这是该 iAP2 tunnel 分支的代码路径，不代表全部 type 130 业务都采用这一方向。

所查发送端虽然创建了 tunnel 读取线程，但它同时实现 TCP 写入；虚拟链路在 tunnel 可用时，优先调用该写入方法。若无 tunnel，另按状态经主控制 `/command` 或 Event 发送。因此不能只凭 `startReading()` 推断“此发送端必须反向使用 type 130”；仅有读取线程也不能证明车机实际通过该 TCP 回传。

此前比较中对“type 130 反向方向”的推断需据此收紧：已确认的是实际出站 TCP 与对端入站 TCP 对齐，以及 Event 回传路径存在；反向 TCP 是否有真实对端数据仍待记录/运行验证。

### 原第 11 章相关备注

所查接收端有实际业务调用：车机主题状态变化/会话同步时发送 `setNightMode`，其 `params.nightMode` 为 Boolean。该命令表达夜间模式，不传 RGB、色板或完整皮肤。iAP2 `0x4300` 的 group 2 子参数 0 则是**手机 → 车机**的 `themeAssetsAvailable` 布尔可用性字段，已存在实际 decoder/消费路径，不是仅有目录声明；它不承载主题资产本体。

所查发送端 Event `/command` 入口先回应 `200`，再分派命令；其业务分派没有 `setNightMode` 分支，进入默认日志路径，没有读取 `params.nightMode` 并切换 UI 的专用处理。因此该接收/发送组合中的“协议请求已回应”不能写成“手机主题已应用”。两端源码路径已确认，实车 UI 效果仍未验证。

### 原第 12 章相关备注

| 数值例子 | 所属命名空间 | 实现中的含义示例 | 正确处理 |
|---|---|---|---|
| `0x00` | Pair-Setup TLV type | Method 字段类型 | 读取 length/value；不是成功码 |
| `0x06` | Pairing TLV type | State 字段类型 | 解出 value 再判断状态 |
| `0x07` | Pairing TLV type | Error 字段类型 | 解释错误 value；不是 HTTP status |
| `0` | 视频帧 header opcode | 某实现的 VideoFrame | 只在该帧格式/版本上下文解释 |
| `1` | 同一帧 header opcode | 某实现的 VideoConfig | 解码器配置数据，不是“成功” |
| `0` | HID `hidInputMode` enum | 某实现的 Default | 仅按该字段 enum 解码 |
| `0` | ChangeModes Entity/AppState/SpeechMode enum | 某些类型中的 None/Invalid | 每个字段单独按 enum 解释 |
| `0` | 某 response 的 status 字段 | 某实现注释中的 no-error | 只对这一字段/消息有效 |
| `0` | StreamType | 某些实现的 Invalid | 不能映射到视频 opcode 0 |
| `0x4301` | iAP2 message ID | CarPlayStartSession | CSM ID，不是 AirPlay Stream type |
| `110` | RTSP stream type | 多实现中的 Screen | 不是 iAP2 endpoint 或 RTP payload type |
| RTP sequence | RTP header 字段 | 包序号 | 与 CSeq、iAP2 sequence、frame counter 分开 |

## 七、分离记录

- 整理前正文 SHA-256：`9414fb976768c074d0546c5584ce6285956baa77e0c334e6d01ca93e85cba319`。
- 第 1 章改为协议范围与术语约定；运行记录、代码对比、验收记录和参考资料移至本文件。
- 正文保留消息方向、字段宽度、请求头、认证状态、媒体 framing、适用 profile 与能力协商条件。
- 主文档不再包含资料引用、核查结论、代码文件/行号、匿名代码快照或具体实现的缺失功能记录。
- 实现特有的分片/容量/超时参数留在本文件，不提升为通用协议常量。
