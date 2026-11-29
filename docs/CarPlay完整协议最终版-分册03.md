# Apple CarPlay 协议说明（分册 03）

[返回目录](CarPlay完整协议最终版.md) · [上一册](CarPlay完整协议最终版-分册02.md) · [下一册](CarPlay完整协议最终版-分册04.md)

<a id="sec-08"></a>

### 8. AirPlay/RTSP 风格会话与消息解析

#### 8.1 RTSP 控制 framing

控制消息使用 RTSP/1.0 风格请求行、header、空行和按 `Content-Length` 定长的二进制 body。请求方法可能包括 `OPTIONS`、`GET`、`POST`、`SETUP`、`RECORD`、`TEARDOWN` 及 buffered-audio 相关方法。

- `CSeq`：请求/响应匹配序号，不是 RTP sequence、iAP2 Link 序号、stream type 或 `streamConnectionID`。
- `Content-Length`：body 的**字节数**，不含 header；空 body 是否省略该 Header 按对应消息格式处理。
- `Content-Type`：指示 body 是 binary plist、TLV8 或 raw binary 等；不可用错误 decoder。
- `X-Apple-StreamID`：某些 `/command` remote-control 分支使用的 stream 标识；不等于 SETUP 中的 `streamConnectionID`。
- RTSP 的 `1.0` 是请求行语法标记，不是 CarPlay 全局协议版本。
- 端口由 listener/socket 成功绑定后返回或经邀请提供；不能把常见默认端口当成跨设备常量。

#### 8.2 能力发现与 SETUP

- **发现/邀请**：可能经 Bonjour/mDNS、已协商 iAP2 信息或已交付 endpoint 发起连接。
- **初始 SETUP**：交换设备/时钟/feature 等会话信息；返回 event、timing、keep-alive 等端口或状态。不能把它当成已打开所有媒体流。
- **`/info`**：查看 displays、显示尺寸/安全区、HID、音频格式、feature 等能力。能力声明只表示候选集合。
- **流 SETUP**：对每个流提交 type、UUID、connection ID 和具体媒体参数；接收端检查支持交集并创建实际 TCP/UDP socket 后回传动态 `dataPort` 等响应字段。
- **event/control 连接**：用于会话命令、输入或状态事件；其连接与每个媒体数据 socket 分离。
- **RECORD**：用于激活/推进会话；与显示/音频 SETUP 的相对时点遵循当前 profile，不规定跨设备统一顺序。
- **反馈/保活**：`/feedback` 用于活动反馈或保活；不是释放媒体流的命令，也不能单独证明媒体正常。
- **TEARDOWN**：可按当前 schema 释放单流或全会话；清理对应 listener、密钥、计数器、计时器和订阅，不能误关仍有效的并行流。

RTSP 控制信息、媒体数据和 iAP2 数据可能并行运行。收到 HTTP 200/RTSP 成功响应、`/info` 列出某流或发出 RECORD，均不能单独证明媒体首包/首帧正常。

#### 8.3 初始会话中常见字段

会话字段可包含 `deviceID`、`model`、`sourceVersion`、`sessionUUID`、`timingPort`、`features`、低功耗保活参数等。字段缺省、类型和编码需按 plist schema 解码。`protocolVersion` 若出现在当前 `/info` schema 中，只能解释为该 schema 的字段；`sourceVersion` 通常是发送端软件信息。二者都不等于统一的 CarPlay 全局版本协商号。

#### 8.4 常用 `/command` 消息

| `type` 字符串 | 方向/动作 | 处理边界 |
|---|---|---|
| `changeModes` | 配件请求 app/resource mode 变化 | 更新资源仲裁，不等于媒体流已建立 |
| `modesChanged` | 发送端通知资源/app state 快照变化 | 只按模式状态处理；不要自动重连全部流 |
| `hidSendReport` | 发送 HID report | 依 HID UUID/descriptor/report ID 解码 |
| `hidSetInputMode` | 更新 HID 输入模式 | 枚举只在该字段空间有效 |
| `requestSiri` | 请求 Siri 预热、按下或释放动作 | Siri 控制信号与麦克风音频分开处理 |
| `setNightMode` | 配件通知夜间模式，`params.nightMode` 为 Boolean | 按当前 UI 状态应用模式；响应不等于主题已经呈现 |
| `requestUI` | 请求显示某 UI/URL（可选） | 校验 profile/显示目标，不推断独立流 |
| `forceKeyFrame` | 请求关键帧 | 不代表 codec 切换 |
| `mediaControl` 等 | 媒体控制动作 | 依 plist params 和会话能力，不与 iAP2 ID 混用 |

具体命令的拼写、参数、方向、状态码和响应 body 以当前协商 profile 与消息 schema 为准。未知命令不能被当作已执行成功。

#### 8.5 RTSP 请求头与主体类型

本节列出 TLV8 配对、binary plist 会话和参数文本请求的报文格式。配对专用 Header 只用于对应认证分支，不能复制到全部 RTSP 请求。

##### 8.5.1 通用报文头

| Header | 内容 | 处理要求 |
|---|---|---|
| `CSeq` | 请求事务编号 | 响应使用相同编号匹配；与 RTP/iAP2 序号分开 |
| `User-Agent` | 发送方标识，例如 `AirPlay/<sourceVersion>` | 按当前 profile 发送；不能当作 CarPlay 协议版本 |
| `Content-Type` | 主体的 MIME 类型 | 与 TLV8、plist、参数文本或原始二进制一致 |
| `Content-Length` | 主体编码后的字节数 | 不计报文头与控制加密外层；无主体时按对应格式写 0 或允许省略 |

##### 8.5.2 按请求区分 Header 与主体

| 请求 | `Content-Type` / body | 专用 Header 或事务要求 | 处理要点 |
|---|---|---|---|
| `POST /pair-setup` | `application/pairing+tlv8`；TLV8 | 使用 HKP 2 配对分支时发送 `X-Apple-HKP: 2` | 按 State/Method/proof/身份材料处理，不能用 plist decoder |
| `POST /pair-verify` | `application/pairing+tlv8`；TLV8 | 对应分支发送 `X-Apple-HKP: 2`、`X-Apple-PD: 1` | PD 用于该验证分支，不是全部请求的通用头 |
| `GET /info` | binary plist 查询分支使用 `application/x-apple-binary-plist` | 主体可为编码后的空 dictionary | 空 plist 不等于零字节 body，长度按编码结果计算 |
| 独立短连接 `GET /info` | 同一 plist 查询格式 | 使用短连接自身的 CSeq | 不共享已有控制连接的事务序列或加密状态 |
| 初始 `SETUP /setup`、流 `SETUP /` | `application/x-apple-binary-plist` | path 与请求 schema 按当前 profile 匹配 | 初始会话与 streams 请求不得混用主体 |
| `RECORD /` | 按当前分支使用 binary plist 或允许的空主体 | 使用当前会话事务编号 | 激活不替代数据端口连接、首帧或音频输出 |
| `POST /command` | `application/x-apple-binary-plist` | 命令位于 plist `type` / `params` | 仅在命令/profile 要求时使用 `X-Apple-StreamID` |
| `POST /feedback` | 可以为空主体 | 空主体长度为 0；MIME 按对应 profile 处理 | 反馈不是 TEARDOWN，也不是 RTP 重传报文 |
| `GET_PARAMETER` / `SET_PARAMETER` | `text/parameters`；例如 `volume` 或 `volume: <dB>` | 参数文本格式 | 不使用 TLV8/plist 解码器处理文本 |
| Event 上 `POST /command` | `application/x-apple-binary-plist` | 维护 Event 事务与对应加密状态 | Event 的 CSeq/key/counter 与主控制连接分开 |

HKP 2 分支的 Pair-Setup 示例：

```text
POST /pair-setup RTSP/1.0
CSeq: <n>
User-Agent: AirPlay/<sourceVersion>
Content-Type: application/pairing+tlv8
X-Apple-HKP: 2
Content-Length: <TLV8字节数>

<TLV8 body>
```

同一验证分支的 `/pair-verify` 另带 `X-Apple-PD: 1`。Header 值不替代 TLV 状态、proof、签名与密钥验证；其它认证 profile 使用其对应的字段。

##### 8.5.3 Header、plist 与加密外层的边界

`audioLatencyMs`、`audioType`、`audioFormat`、`input`、`streamConnectionID`、display `uuid` 与 `latencyMs` 属于相应 SETUP 的 plist body，不是 RTSP Header。字段是否必填取决于对应 schema。

实际行分隔符为 CRLF，报文头结束为 CRLF CRLF；示例占位符不可直接发送。`Content-Length` 是该 RTSP body 的明文字节数，不包括报文头、外层长度前缀或 AEAD tag。控制通道加密时，先恢复 RTSP 明文，再按 Header 定长解析。

##### 8.5.4 Header 作用域与错误状态

配对、能力查询、会话 SETUP 和运行期命令有不同主体与状态条件。接收方按方法、path、Header、body 和当前状态处理，不能仅凭某个 Header 认定认证成功。`400/401/403/404` 等错误按所属控制事务处理，不应直接映射为 iAP2 或 TLV 错误值。

## 第四部分：显示区域与音视频/数据通道

分别处理合成 UI、独立显示、音频方向、时钟与数据流。

<a id="sec-09"></a>

### 9. 显示区域、媒体流和功能范围

#### 9.1 车机画面区域不等于独立通道

- **主 CarPlay 画面**通常是一条完整的合成显示流。Home/应用列表、Dock、Dashboard、多卡片、地图、媒体界面、Siri 界面和系统提示属于这张画面中的 UI 区域；不能仅因名称不同，就认定每个区域各有独立视频流。
- **Dock**的位置/显示方式可受显示区域能力或 UI 状态影响；这并不自动意味着单独的 Dock 视频连接。
- **Dashboard**是主 UI 的内容布局，不是由“Dashboard”这个词即可推断出的独立 wire stream。
- **可选仪表/副屏**可以由单独显示目标和流承载；是否建立取决于双方能力与实际 SETUP。主屏有画面不证明副屏已协商。
- **HUD**可由结构化路线/转向数据驱动车厂接口显示，不必是视频流。仪表地图卡片可用显示流，HUD 箭头/距离也可能走结构化数据；二者可以并存但不是同一通道。
- 车辆原生 UI（空调、车辆菜单、原生侧栏等）是否覆盖或并列显示，由车机系统管理，不应误认为手机发来的 CarPlay UI 区域。

主屏与副屏是独立显示目标；Dock、Dashboard 和卡片布局不因此各自占用独立视频流。

#### 9.2 流类型与关联参数

| Stream type | 用途 | 必须同时检查 |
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

流类型的含义还须结合当前 profile 与能力。尤其 `type=130` 不是单一业务：iAP2 中继、车辆数据、UI 同步、视频控制等路径可能依 `clientTypeUUID` 或 profile 区分。

<a id="sec-10"></a>

### 10. 媒体、编解码及低层 framing

#### 10.1 屏幕视频

显示流按以下步骤建立：读取 `/info` 中的显示 UUID/尺寸 → SETUP 目标流 → 取得动态 dataPort 与参数 → 建立 TCP 数据连接 → 接收 codec configuration → 按帧解密/解码并送往对应显示目标。

本节描述采用 128 字节屏幕头的分支：offset 0 是 u32LE body 长度，offset 4 是 opcode，后续字段包含时间等参数。opcode 0 表示 VideoFrame，opcode 1 表示 VideoConfig。

采用 ChaCha20-Poly1305 的视频分支以原始 header 为 AAD，并独立维护 frame counter。VideoConfig 可以包含 `avcC`（H.264）或 `hvcC`（H.265）；配置帧与视频帧按各自 opcode 处理，不能统一当作加密视频负载。

NAL 长度宽度由 codec configuration 决定：对应 `avcC[4]` 或 `hvcC[21]` 的低两位表示 `lengthSizeMinusOne`，长度宽度为该值加 1；该格式采用 1/2/4 字节长度，保留值 3 应拒绝。配置声明四字节时按四字节大端读取 NAL 长度；不得把固定四字节假设用于所有配置。按正确宽度拆分 NAL 后转换为目标 decoder 接受的格式。

视频 TCP、RTSP 控制和 type 130 数据连接相互独立；该屏幕 framing 不应直接当作 RTP 包解析。

#### 10.2 音频、codec 与协商

- `type` 是流用途编号；`audioType` 表示具体音频业务/用途；`audioFormat` 通常是位掩码或 profile 值。三者不能互换。
- 音频能力可包含 PCM 多采样率/位深、AAC-LC、AAC-ELD、Opus、ALAC 等；codec 能力声明不替代当前流的格式接受与编解码状态。
- 实际使用格式需结合 `/info` 能力、SETUP 中的 `audioFormat`、采样参数、通道数、输入标志及最终响应。不能将 CarPlay 说成固定 AAC 或所有音频流一种格式。
- 实时音频常见 UDP/RTP 承载；可以另设 control/timing socket。RTP sequence/timestamp、RTSP CSeq、iAP2 sequence 互不相同。
- 音乐/导航/提示音/电话下行一般是手机 → 车机；麦克风上行是车机 → 手机。Siri 的按钮/动作命令与麦克风音频数据需分离处理。
- buffered audio 与低延时 RTP audio 是不同用途；`SET...`/anchor/flush 等控制方法仅在对应能力启用时处理。

##### 10.2.1 音频格式位

以下列出本节音频格式 profile 的 PCM/AAC-LC/Opus 值。只有双方声明并接受的格式可用于当前流。

| 格式位 | 格式 |
|---|---|
| `0x4 / 0x8` | PCM 8 kHz，mono / stereo |
| `0x10 / 0x20` | PCM 16 kHz，mono / stereo |
| `0x40 / 0x80` | PCM 24 kHz，mono / stereo |
| `0x100 / 0x200` | PCM 32 kHz，mono / stereo |
| `0x400 / 0x800` | PCM 44.1 kHz，mono / stereo |
| `0x4000 / 0x8000` | PCM 48 kHz，mono / stereo |
| `0x400000 / 0x800000` | AAC-LC 44.1 / 48 kHz，stereo |
| `0x10000000 / 0x20000000 / 0x40000000` | Opus 16 / 24 / 48 kHz 的格式/时钟档位；解码输出可以使用 48 kHz，RTP 时钟仍按选定档位处理 |

能力集合可使用位 OR；选定流的格式按 SETUP 与对应 schema 确定。AAC-ELD、ALAC 或其它 codec 仅在相应能力与处理分支存在时启用。无法匹配的压缩格式不能擅自当作 PCM 解码，应按当前协商策略拒绝或重新选择格式。

##### 10.2.2 实时音频 AEAD 与控制通道

采用本节 AEAD 布局的实时音频包为 `RTP header[12] | ciphertext | tag[16] | nonceSuffix[8]`。AAD 使用 RTP header 字节 **4–11（timestamp + SSRC）**，nonce 为四字节零与末尾八字节 suffix 拼接。其它安全 profile 必须使用其对应的 AAD 与 nonce，双方不得混用。

音频 `controlPort` 与 Timing 端口分别处理对应控制报文。端口被分配不表示所有重传操作都已启用；`0xD5/0xD6` 等重传控制只在对应能力与报文格式支持时使用。

#### 10.3 Timing 与时钟同步

Timing port 用于会话媒体时钟同步，不等同于媒体 RTP 负载或互联网 UDP/123 公共 NTP 服务。本节 Timing 分支使用类型字节 `210/211`（`0xD2/0xD3`）的 32 字节请求/响应：offset 8/16/24 是 NTP 风格 originate/receive/transmit 时间字段，响应回显请求的 transmit 值作为 originate，并据此估算时钟偏移与 RTT。

这不是通用 48 字节 NTP 报文；RTP 音频 timestamp 使用采样时钟域，也不能直接当墙钟毫秒。`212–214` 的 time-announce/重传控制与 Timing 请求/响应不是同一操作，必须按对应端口和 profile 分别解码。

#### 10.4 Data stream / type 130

type 130 本身不足以判定业务。至少需要结合 `clientTypeUUID`、stream ID、profile、端口分配、连接方向和数据包内层格式。业务分支可以包括 iAP2 tunnel、车辆状态、UI 同步、视频播放控制/设置等。即使两个连接都协商 type 130，也不表示它们有相同 message schema、密钥或服务行为。

对 tunnel 还要区分外层 TCP、加密长度帧、内部 package header、iAP2 Link 与 CSM。本节 iAP2 tunnel 分支为 `length:u16LE | AEAD ciphertext/tag`，内层有 32 字节 package header，offset 0 为 u32BE 总长，offset 16 的 `comm` 表示该 iAP2 载荷分支。一次 TCP read 不能直接当作一条 CSM。

##### 10.4.1 iAP2 tunnel 收发方向

在采用 TCP 输入与 Event 回传的 iAP2 tunnel 分支中，**手机 → 车机的 iAP2 link bytes 经 type 130 TCP 发送；车机 → 手机的 bytes 经 Event `/command` 的 `iAPSendMessage` 发送。**该方向只属于此分支，不能套到全部 type 130 业务。

未使用独立 tunnel 的虚拟 iAP2 链路可以按当前 profile 通过主控制或 Event `/command` 承载。发送方应采用对端支持且当前有效的路由，分别维护 Link、CSM 与外层加密状态，不能把相同 bytes 任意写到另一条连接。

TCP 连接由哪一方发起，不决定业务数据方向；方向由该数据流的 profile 和内层消息定义决定。

## 第五部分：运行期事件、控制码与生命周期

输入、资源状态与结构化数据并行运行，按作用域暂停和释放。

<a id="sec-11"></a>

### 11. 用户输入、资源状态、模式与车辆事件

#### 11.1 输入

HID report descriptor 决定 report ID、坐标范围、按钮/接触状态和格式。要先将触摸点按屏幕实际尺寸、缩放、黑边、安全区域和旋转映射到协商坐标空间，再生成匹配 descriptor 的报告。旋钮、物理按键也可能使用不同 HID usage 或控制消息。不能假定一个“tap”字符串/操作码跨所有接收端通用。

#### 11.2 Siri/语音控制

Siri 请求可区分预热、按下、释放等动作；应按协商动作状态发送成对事件。动作控制只启动语音交互，不代表麦克风数据通路已协商或成功。麦克风必须有对应输入流、codec、方向、权限和音频端口。

#### 11.3 模式/资源与夜间主题

`changeModes`、`modesChanged` 与资源归属/应用状态有关；收到模式变化不意味着需要重建每一路媒体。某些字段中的数值 0 可能表示 `None`、`Invalid` 或该字段成功状态，具体由字段及消息上下文定义；绝不可用全局“0=成功”规则解码。夜间 UI/昼夜模式状态与车机环境光/灯光传感器值、宿主主题及显示流本身不是同一命名空间。

##### 11.3.1 夜间模式与主题资产不是同一个字段

车机主题状态变化或会话同步时，可按能力发送 `setNightMode`，其 `params.nightMode` 为 Boolean。该命令表达夜间模式，不传 RGB、色板或完整皮肤。iAP2 `0x4300` 的 group 2 子参数 0 则是**手机 → 车机**的 `themeAssetsAvailable` 布尔可用性字段，不承载主题资产本体。

手机按当前显示目标和 UI 状态处理 `params.nightMode`；控制事务响应与主题呈现是不同状态。未知或不支持的命令应按当前扩展/错误策略处理，不能被当作已经应用到 UI。

#### 11.4 导航、车辆和媒体元数据

- iAP2 Route Guidance endpoint 可交换路线、转向、车道指导等结构化信息；字段、方向和可用性依能力/订阅。
- 车机厂商可把路线结构化数据映射到仪表/HUD；收到数据不保证车辆固件存在兼容呈现 API。
- 车辆状态、定位、电话、媒体库与 Now Playing 信息可能走 iAP2 endpoint 或其他 profile 通道；不是视频，也不是统一的 `/command` 事件总线。
- 结构化数据未出现可能是功能未协商、未订阅、无权提供、当前无事件或该 profile 不支持，不能据此断言手机/车机不具备功能。

<a id="sec-12"></a>

### 12. 编号命名空间速查：`0` 不代表通用成功

| 数值例子 | 所属命名空间 | 字段含义 | 正确处理 |
|---|---|---|---|
| `0x00` | Pair-Setup TLV type | Method 字段类型 | 读取 length/value；不是成功码 |
| `0x06` | Pairing TLV type | State 字段类型 | 解出 value 再判断状态 |
| `0x07` | Pairing TLV type | Error 字段类型 | 解释错误 value；不是 HTTP status |
| `0` | 视频帧 header opcode | 该视频帧格式中的 VideoFrame | 只在该帧格式/版本上下文解释 |
| `1` | 同一帧 header opcode | 该视频帧格式中的 VideoConfig | 解码器配置数据，不是“成功” |
| `0` | HID `hidInputMode` enum | 采用 Default=0 的 enum 分支 | 仅按该字段 enum 解码 |
| `0` | ChangeModes Entity/AppState/SpeechMode enum | 采用 None/Invalid=0 的字段分支 | 每个字段单独按 enum 解释 |
| `0` | 某 response 的 status 字段 | 采用 status=0 表示 no-error 的响应分支 | 只对这一字段/消息有效 |
| `0` | StreamType | 采用 Invalid=0 的流枚举分支 | 不能映射到视频 opcode 0 |
| `0x4301` | iAP2 message ID | CarPlayStartSession | CSM ID，不是 AirPlay Stream type |
| `110` | RTSP stream type | 主屏显示流 | 不是 iAP2 endpoint 或 RTP payload type |
| RTP sequence | RTP header 字段 | 包序号 | 与 CSeq、iAP2 sequence、frame counter 分开 |

<a id="sec-13"></a>

### 13. 生命周期：暂停、恢复与退出

#### 13.1 暂停与恢复

**暂停/恢复**：暂停时可能静音/停送媒体、切换资源状态或 TEARDOWN 某流；恢复后按仍有效的 session/端口继续，若协商已失效才重新 SETUP。会话应处理重连、超时与旧密钥/计数器失效。

应分别维护“资源暂时不归手机”“停止送媒体”“单流被释放”“整个会话失效”状态。这些状态不等价；恢复是否需要重新 SETUP 取决于对应状态是否仍有效，不能单凭屏幕切走就复用全部旧端口。

#### 13.2 单流与全会话释放

**结束**：任一端可触发单流或会话 TEARDOWN；释放媒体 socket、event/timing listener、iAP2 tunnel/订阅及临时密钥状态。底层 USB 拔出、蓝牙断开或 Wi-Fi 丢失也应进入相同的清理状态机，而非等待正常 TEARDOWN。

按当前 TEARDOWN schema 确定释放范围；不要仅用一个 stream type 推断所有同类连接都应关闭。媒体流、Event、Timing、控制连接与 iAP2 订阅各有生命周期，释放一个显示目标不必自动结束其它显示或音频。

#### 13.3 异常断链与重连

USB 拔出、TCP EOF、超时、网络切换或设备切换应触发对应失效处理。重新连接时重新确认端点、能力、认证状态和密钥作用域；不能把旧 session 的临时密钥、nonce/counter 或 connection ID 无条件继承到新 session。已保存的长期配对记录与临时会话状态分开管理。

#### 13.4 资源释放完成条件

- 单流退出：该流不再收发/解码，相关 socket 与临时状态已释放，仍有效的并行流保持运行。
- 全会话退出：控制/Event/Timing/媒体/tunnel 的线程、socket、计时器与订阅均已停止或移交到明确的新状态。
- 重新建立：日志能区分旧会话结束与新会话开始，不混用旧 CSeq、RTP sequence 或加密计数器；具体初始值仍按所属协议规则设置。

## 第六部分：协议分支与错误处理

依能力与 profile 处理可选功能、格式兼容和各层错误。

