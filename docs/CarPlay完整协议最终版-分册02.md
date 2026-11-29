# Apple CarPlay 协议说明（分册 02）

[返回目录](CarPlay完整协议最终版.md) · [上一册](CarPlay完整协议最终版-分册01.md) · [下一册](CarPlay完整协议最终版-分册03.md)

<a id="sec-05"></a>

### 5. 无线接入：蓝牙引导与 Wi-Fi 承载

#### 5.1 常见分工

蓝牙引导分支使用经典蓝牙/BR-EDR 与 RFCOMM 承载早期 iAP2 控制，后续交换 Wi-Fi 配置/启动信息；显示与多数实时媒体随后走 Wi-Fi 上的 IP/TCP/UDP。不能将此描述成“视频经 BLE GATT 传输”。BLE、经典蓝牙、RFCOMM 与 Wi-Fi 的选择以实际设备和 profile 为准。

Wi-Fi 网络可由接收端创建 P2P group、Local-Only Hotspot、车机热点或复用现有网络。**P2P、热点、已有 WLAN 是网络拓扑/建网方式；不是 CarPlay 协议版本。** 手机收到 iAP2 配置参数并不单独证明最终连接是 Wi-Fi Direct、AP 模式还是既有 WLAN；应结合接口状态、SSID/BSSID、P2P group 信息和路由确定实际拓扑。

#### 5.2 iAP2 无线配置消息的判读

Wi-Fi 配置相关消息：

| iAP2 ID | 常见命名 | 业务方向 | 注意事项 |
|---:|---|---|---|
| `0x5700` | RequestWiFiInformation | 配件 → 手机 | 请求手机侧可用于交接的信息 |
| `0x5701` | WiFiInformation | 手机 → 配件 | 常见 schema 涉及 SSID、密码/安全类型、信道等字段；按当前 schema 解码 |
| `0x5702` | RequestAccessoryWiFiConfigurationInformation | 手机 → 配件 | 手机请求配件网络配置 |
| `0x5703` | AccessoryWiFiConfigurationInformation | 配件 → 手机 | 返回配件网络配置；不表示只凭该消息即可确定拓扑或连接完成 |

字段按照当前消息 schema 与连接分支解释。无线建立可能与 iAP2 消息、Bonjour/mDNS、接收端邀请、网络关联和 IP 配置并行或交错；必须以真实状态与报文确认，不可假设唯一固定的先后顺序。

#### 5.3 发现与邀请

接收端可发布 Bonjour/mDNS 服务并等待 control 邀请；发送端也可能从 iAP2 已交付地址/端口连接。服务名、TXT 属性、端口和发现顺序因连接 profile 不同。mDNS 只负责局域网服务发现，不承担媒体流或认证本身。无线链路上的经典 RFCOMM 配对/加密与 AirPlay pairing 是不同过程。

AirPlay 服务通过 `_airplay._tcp` 发布；TXT 属性可包含 `deviceid`、`features`、`flags`、`model`、`srcvers`、`protovers`、`pi` 和 `pk`，SRV 提供目标和端口。它们是发现提示，不能替代会话能力、身份验证或流 SETUP。

若端点是 IPv6 link-local（`fe80::/10`），连接时还必须指定当前车机 WLAN 的接口作用域；未带作用域的地址不能唯一确定出接口。获得 Wi-Fi 后再解析/连接端点，并在 RTSP、Event 和媒体 socket 中保持该作用域。

#### 5.4 反向手机控制探测

采用反向控制探测的连接由车机发现手机的 `_carplay-ctrl._tcp`，向手机服务发送 **`GET /ctrl-int/1/connect HTTP/1.1`**，携带 `AirPlay-Receiver-Device-ID`。该请求不属于主 AirPlay 控制连接，也不是 `/command`。

Header 中的设备标识按手机控制服务的格式约定编码。使用数值标识时，应将标识转换为约定的整数文本；去冒号后的十六进制文本与十进制数值字符串不是相同编码，不能混用。

手机的空体成功响应仅确认该控制请求被接收；主控制连接、身份认证、流 SETUP 和媒体输出仍分别推进。设备标识本身不替代配件身份认证。

<a id="sec-06"></a>

### 6. iAP2 Link、CSM 与控制消息

#### 6.1 Link 层与 CSM 层

iAP2 字节流中的 Link framing 与其上层 Control Session Message (CSM) 必须分开解析。

- **Link 同步**：marker/detection、SYN 参数协商、ACK 确认进入可传输状态；Link 还有序号、确认号、会话和校验等可靠传输信息。它不是 TCP SYN/ACK。
- **Link frame**：9 字节 Link 头包含 marker、长度、flags、sequence/ack、session ID 与 header checksum；有 payload 时还存在 payload checksum。本节使用 9-byte header 布局；其它 Link 版本应按对应格式和协商值处理。
- **CSM**：在协商的控制 session 上承载消息。本节 CSM framing 使用 `0x4040` 标记、消息总长度、16-bit message ID、参数列表。参数项按长度、参数 ID、value 编码；参数 ID 可重复，也可嵌套分组，不能无损地直接压成键值 map。
- 一次 socket read/USB transfer/RFCOMM read 不必等于一个 Link frame 或 CSM。接收方必须缓冲、按长度重组、处理分片、校验和重传状态。
- control session ID、传输 session 数值与 Link 版本须通过实际协商取得，不可跨设备硬编码。

##### 6.1.1 线格式与校验

9 字节 Link 与其控制会话中的 CSM 按以下格式编码：

```text
Link = FF 5A | packetLength:u16BE | flags:u8 | seq:u8 | ack:u8 | session:u8 | headerChecksum:u8
       [payload | payloadChecksum:u8]
CSM  = 40 40 | messageLength:u16BE | messageID:u16BE | parameters
Param = parameterLength:u16BE | parameterID:u16BE | value
```

- Link 固定头为 9 字节；无 payload 时包长为 9，有 payload 时为 `payload字节数 + 10`。
- checksum 为对应字节和的负值取低 8 位；**包含 checksum 后总和模 256 为 0**。头校验与 payload 校验分别计算，不是 CSM 自带另一个校验字段。
- CSM 头为 6 字节，消息长度包含该头；参数头为 4 字节，参数长度包含参数头。group 的 value 内继续使用同一参数结构。
- detection 实际比较完整 `FF 55 02 00 EE 10` 六字节，不是只匹配前两个字节 `FF 55`；Link marker 为 `FF 5A`。

##### 6.1.2 Session 描述与用途

Session 用途依据链路描述与能力匹配。采用 `10/11/12` 会话配置时，它们分别用于控制、扩展附件和文件数据；这些数值属于该配置，不应跨设备固定套用。接收方必须使用当前连接能够识别和支持的 session，不得将未知 session 的 payload 当作 CSM 或媒体。

#### 6.2 Identification 与 iAP2 认证

身份识别与认证消息按能力选择：

| ID | 常见名称 | 常见角色方向 | 处理原则 |
|---:|---|---|---|
| `0x1D00` | StartIdentification | 手机 → 配件 | 开始身份/能力交换 |
| `0x1D01` | IdentificationInformation | 配件 → 手机 | 配件身份、传输与支持消息能力等 |
| `0x1D02` | IdentificationAccepted | 手机 → 配件 | 接受身份/能力声明 |
| `0x1D03` | IdentificationRejected | 手机 → 配件的识别结果 | 拒绝/协商失败；按状态处理 |
| `0x1D05` / `0x1D06` | Cancel/Update Identification | 通常配件 → 手机 | 会话取消或更新，按当前 schema 解释 |
| `0xAA00`–`0xAA05` | 配件认证相关消息 | 双向、分消息方向 | 证书、challenge、签名响应、成功/失败状态 |
| `0xAA10`–`0xAA15` | 设备认证相关消息 | 双向、分消息方向 | 设备证书/challenge/响应状态；仅在相应能力启用时使用 |

iAP2 配件认证交互为：请求证书 → 配件返回证书 → 手机发送 challenge → 配件返回签名响应 → 手机发认证通过或失败状态。payload、算法和证书链按对应认证 profile 处理；认证状态必须来自适用的证书链与 challenge 签名校验，不能以任意成功消息替代校验。

#### 6.3 可选功能 endpoint 族

| ID 范围/示例 | 功能族 | 典型功能，不代表每台车必需 |
|---|---|---|
| `0x4300`–`0x4301` | CarPlay availability/start session | 手机声明可用；配件请求/启动会话并提供所需连接信息 |
| `0x5000`–`0x5003` | Now Playing | 订阅/停止更新、媒体信息更新 |
| `0x5200`–`0x5204` | Route Guidance | 路线/转向/车道信息订阅与更新，可用于结构化仪表/HUD输出 |
| `0x4154`–`0x4161` | Communications/Call state | 通话状态、接听/结束/切换/DTMF 等，取决于双方支持 |
| `0x4C00`–`0x4C09` | Media Library | 媒体库信息订阅、选择与播放控制 |
| `0x4E09`–`0x4E0E` | Device notifications | 设备/语言/时间/传输状态更新 |
| `0x6800`–`0x6803` | HID/USB-host related | 按 endpoint 定义传 HID 报告或控制 HID 生命周期 |
| `0xAE00`–`0xAE02` | Power | 电源更新订阅/通知 |
| `0xA100`–`0xA101` 等 | Vehicle status | 车辆状态请求/更新；不是所有 CarPlay 连接都有此数据 |
| `0xFFFB` | Location/NMEA 类数据 | 定位数据载荷按对应 endpoint/schema 处理 |

端点 ID 只在 iAP2 控制消息空间中解释。可选 endpoint 依据支持消息列表、订阅状态和对应 schema 启用；不支持的消息不能被当作已经执行成功。

#### 6.4 车机回传事件的识别方法

接收数据后按以下顺序识别，不要只看数值：

1. **确定承载层**：USBMUX、RFCOMM、iAP2 Link/CSM、RTSP event/control socket、RTP/UDP 或 data stream。
2. **恢复完整消息**：按所属层的长度字段、分片/序号与校验重组。
3. **读取命名空间**：iAP2 用 16-bit endpoint ID；RTSP `/command` 用 plist 的字符串 `type`；HID 用已协商 report descriptor/report ID；媒体包用 stream 与 codec framing。
4. **确定发送角色/方向**：按协议角色和 endpoint/命令 schema 判定，不要用 socket client/server 角色代替手机/配件方向。
5. **在会话状态中处理**：检查资源状态、订阅状态、stream ID、UUID、连接 ID与当前配对密钥/计数器。
6. **未知消息**：保留可诊断的非敏感信息，拒绝危险的默认动作；按当前 profile 的错误/扩展策略响应。不得伪造成功、认证通过或已建立媒体流。

触摸点击/滑动通常由 HID report 中的坐标、按钮、接触状态及 report descriptor 定义；没有一个跨通道通用的“点击 opcode”。音乐上一首/暂停可能由 iAP2 media control、RTSP event command 或 HID/旋钮输入承载，必须从外层 framing 和 endpoint/type 判断。夜间模式可作为资源/显示状态变化通知，但不能与车辆灯光状态或媒体流重建混为一谈。

#### 6.5 字段宽度与参数作用域

以下列出识别与会话配置分支的字段；参数 ID 仅在对应消息和 group 内有效：

| 消息/参数路径 | 实际编码或解释 | 不能混用的边界 |
|---|---|---|
| `0x1D01` 顶层参数 6 / 7 | 分别为**配件发送 / 配件接收**的消息列表，成员为 u16BE | 方向以配件为参照，不是当前 socket 的读/写方向 |
| `0x1D01` group 24 | Wireless CarPlay transport 描述 | 不是 `0x4301` 的 wireless group 编号 |
| `0x1D01` Bluetooth group 17 子参数 3 | 原始 6 字节 MAC | 不带冒号或 NUL；不能按字符串解码 |
| `0x4301` group 0 / 1 | 分别是 wired / wireless 参数分支 | 有线与无线不能套用同一子参数 schema |
| `0x4301` 顶层参数 2 | 端口以 u32BE 编码并按无符号值解码 | 端口值较小也不能擅自改为 u16 |
| `0x4301` 顶层参数 3 / 4 / 5 | 设备标识 / 公钥文本 / 版本文本 | 设备标识、公钥和协议/软件版本各自解释 |
| iAP2 字符串 | 字符串采用 UTF-8 与末尾 NUL | NUL 计入参数长度；原始 Data 不自动按字符串解码 |
| transport identifier 中的 MAC | 对应通知路径可使用末尾 NUL 的文本 | 与 Identification 中原始 MAC 的封装不同 |

#### 6.6 Now Playing 封面与文件通道

Now Playing 的 artwork transfer ID 用于关联封面文件，属性 26 携带 1 字节 transfer ID。文件数据在对应 file session 上传输；采用 10/11/12 会话配置时，file session 为 12。

```text
transferID:u8 | control:u8 | data
```

Setup 元数据包含文件长度 u64BE 和文件类型 u16BE，图像分支使用类型 2。数据控制值 `0x80/0x00/0x40/0xC0` 分别表示首块/中间块/末块/单包首末。

接收方按 transfer ID、块状态和声明长度重组文件，处理对应回复、取消和失败状态。文件大小与超时限制按当前传输能力配置，不作为所有设备的固定值。文件传输完成、Now Playing 元数据更新与封面呈现是不同状态。

## 第三部分：身份验证、加密与 RTSP 会话

按当前认证与会话 profile 选择密码套件、请求格式和流参数。

<a id="sec-07"></a>

### 7. 配对、身份验证、密钥与加密边界

#### 7.1 不同层的安全机制不能合并成“认证版本”

| 机制 | 所在层 | 主要用途 | 不等于 |
|---|---|---|---|
| USB Lockdown pairing/session/TLS | USBMUX 服务流 | 设备信任、启动受限服务、保护服务连接 | iAP2 MFi 或 AirPlay 配对 |
| iAP2 MFi accessory authentication | iAP2 endpoint | 配件证书与 challenge-response 身份验证 | Lockdown 配对或 AirPlay pair-verify |
| AirPlay `pair-setup` | RTSP 控制 + TLV8 | 建立并保存双方长期配对身份 | 单次媒体流 SETUP |
| AirPlay `pair-verify` | RTSP 控制 + TLV8 | 使用既有配对身份证明双方并派生控制密钥 | MFi accessory authentication |
| `/auth-setup` | RTSP 控制的特定认证分支 | MFiSAP/配件身份认证分支 | pair-setup/verify 的替代名 |

出现哪些机制及其顺序依设备、iOS、配件 profile 与连接分支。`X-Apple-HKP: 2`/`3` 等单个 header 值不能独立决定 SRP、MFi、HKDF 或协议总版本。

#### 7.2 Pair-Setup / Pair-Verify TLV8 的解码

TLV8 基本元素为 `type (1 byte) | length (1 byte) | value (length bytes)`，可重复分片/拼接的类型需按 TLV 规则处理。**Type 与 value 是不同含义**：例如 Pair-Setup/Pair-Verify 中 `0x06` 是 State 的 TLV type；其 value 才是 M1、M2 等状态值。`0x07` 是 Error 的 TLV type；error value 才是具体错误。`0x00` 是 Method 的 TLV type，它不是全局成功码。

采用 SRP 配对分支时，Pair-Setup 按以下状态交换：

| 状态 | 方向 | 作用 |
|---|---|---|
| Pair-Setup M1 | 手机 → 配件 | 提交 state=1/方法 |
| M2 | 配件 → 手机 | state=2，SRP salt 与服务端公开参数 |
| M3 | 手机 → 配件 | state=3，客户端公开参数与 proof |
| M4 | 配件 → 手机 | 校验 proof 后 state=4/server proof；失败应带错误 |
| M5 | 手机 → 配件 | state=5，加密的长期身份、公钥、签名 |
| M6 | 配件 → 手机 | state=6，加密的配件身份、公钥、签名，保存配对关系 |

本节描述的 SRP 分支采用 SRP-6a、3072-bit group 与 SHA-512；身份部分使用 Ed25519、HKDF-SHA512 和 ChaCha20-Poly1305。Pair-Verify 使用临时 X25519、Ed25519 身份签名与 HKDF-SHA512，并按读写方向派生控制密钥。密码套件必须匹配当前认证 profile，不能仅凭单个 Header 或软件版本选择。任何 proof、签名、证书链或 AEAD tag 验证失败都必须终止/拒绝该认证阶段，而非设置已验证状态。

##### 7.2.1 Pair-Verify 的四个状态（两轮请求/响应）

M1–M4 是 TLV state，不表示四次客户端请求。每一轮交换后的身份、签名和状态检查按下表进行：

| 状态 | 方向 | 处理节点 |
|---|---|---|
| M1 | 手机 → 配件 | 提交临时公钥与 state=1 |
| M2 | 配件 → 手机 | 返回临时公钥及加密身份/签名材料；手机应按已绑定的配件身份验证 |
| M3 | 手机 → 配件 | 提交加密的本端身份/签名材料与 state=3；配件验证手机身份 |
| M4 | 配件 → 手机 | 返回验证阶段结果；仅在本端所需验证成功后按该分支切换控制密钥状态 |

密码套件与当前认证分支及能力一致；`sourceVersion`、HKP header、响应长度或“成功”文本都不能独立确认密码套件。

#### 7.3 MFiSAP `/auth-setup` 分支

本节描述请求版本 1 的 MFiSAP 二进制分支：

```text
请求：version:u8=0x01 | 手机临时X25519公钥[32]
响应：配件临时公钥[32] | certLength:u32BE | certificate
      | signatureLength:u32BE | encryptedSignature
```

该响应布局用于普通 MFi 证书分支。采用 BAA 的分支另有叶证书和中间证书封装，不能套用单证书布局。

双方通过临时 X25519 密钥计算 shared secret。签名输入按认证接口版本处理：major 2 分支对双方临时公钥拼接值求 SHA-1，SHA-256 分支使用相应摘要，再送入配件签名接口。AES key/IV 分别取 `SHA1("AES-KEY" || shared)` 与 `SHA1("AES-IV" || shared)` 的前 16 字节，用 AES-128-CTR 封装签名。

认证接口版本不是 CarPlay 全局版本，也不是 HKP Header 值。验证方须检查适用的证书、身份和签名；请求长度正确或成功响应不能替代验证。

#### 7.4 密钥和帧加密原则

- 控制连接、屏幕、音频和 data stream 可能具有不同的派生标签、key、nonce/counter 和生命周期。不能复用某个流的密钥或计数器到另一个流。
- 加密方向分别维护读/写 key 与 nonce/counter；发送端和接收端对方向的命名取决于各自角色。
- 采用控制 AEAD 的 Pair-Verify 分支使用长度前缀与 ciphertext/tag；长度字节序、AAD、nonce 和加密切换点须与当前 profile 一致。
- TLS record、AirPlay 控制加密帧、视频 AEAD、音频 RTP 密文不是同一种加密封装。
- 不记录或外传配对私钥、session secret、密码、MFi 私有材料、真实 Wi-Fi 凭据或可重放认证 payload。

##### 7.4.1 控制/Event AEAD 封装

```text
length:u16LE | ciphertext[length] | Poly1305 tag[16]
AAD   = 原样的两字节 length
nonce = 00 00 00 00 | frameCounter:u64LE
```

读写 key/counter 独立；解密成功后按完整 AEAD frame 推进读 counter，而不是按 TCP read 或 CSeq 推进。在明文 M4 后切换的分支中，先完整发送 Pair-Verify M4 响应，再启用控制 cipher；不能把 M4 提前按尚未切换的密钥状态加密。

共同的派生规则包括 `Control-Salt` 与 `Control-Write-Encryption-Key` / `Control-Read-Encryption-Key`，Event 使用独立 `Events-Salt` 与相应读写标签。本节分支的方向为：手机 → 车机的主控制 key 对应 Write 标签，反向对应 Read 标签；不能仅凭接收端变量名推断方向。

分片大小必须落在当前 profile 与对端允许的范围内；一个 RTSP 消息可以分为多个 AEAD frame。TCP 或以太网 MTU 不能直接代替协议帧长度限制，帧 counter 也不能按网络分片数推进。

##### 7.4.2 媒体与 tunnel 的派生参数

采用该媒体 AEAD 分支的屏幕/音频以共享密钥为输入，salt 为 `DataStream-Salt` 与 connection ID 的十进制文本拼接，输出方向使用 `DataStream-Output-Encryption-Key`；iAP2 tunnel 使用自己的 seed 构造 salt。**connection ID 与 seed 不能互换。**麦克风输入方向按对应输入流 profile 独立选择派生标签，不得复用下行方向的 key/counter。

