# CarPlay 发送端与 USB / 无线协议深度分析（分册 01）

[返回目录](CarPlay发送端与USB无线协议深度分析.md) · [下一册](CarPlay发送端与USB无线协议深度分析-分册02.md)

# CarPlay 发送端与 USB / 无线协议深度分析

> 日期：2026-10-31。范围：已下载的公开源码及仓库握手记录。本文以 CatPlay 发送侧/双角色适配器为分析主线，DiPlay、CarDeck 和握手记录用作对照；本文是源码导读与协议交互重建，**不是 Apple 完整、正式或跨版本通用的 CarPlay 协议规范**。未进行实车连接、网络抓包、固件刷写或 Android/Rust 工程构建。不得据此声称已通过 MFi 认证或量产兼容验证。
>
> 配套阅读：[CarPlay 功能与通道分析](CarPlay功能与通道分析.md)、[控制码/认证/媒体格式详解](CarPlay控制码认证与媒体格式详解.md)、[iAP2 endpoint 全量字典](CarPlay-iAP2控制码字典.md)（[CSV](CarPlay-iAP2-endpoints.csv)）。Apple 公共配件指南不包含完整 CarPlay 协议；MFi 受限规范、Apple iOS 原生源码及未捕获的分支，不在本次可证实范围内。

## 1. 成功条件与证据等级

**本文阅读标记：**【CatPlay源码事实】仅表示检出版本中的实现；【与其他公开实现的差异】表示相对 DiPlay、CarDeck 或仓库握手记录观察到的路径/能力差异；【协议规范未证实】表示没有足够的 Apple 公开规范证据判定为标准差异。本文所说“CatPlay 差异”不等同于“CatPlay 违反 CarPlay 协议”。

本次工作按以下条件验收：

1. 下载并记录真正的发送端候选，区分发送端、接收端、盒子客户端和 CarLife。
2. 给出 USB 与无线建立过程、请求方向、协议层、关键字段及源码入口。
3. 把媒体协商、控制、视频、音频、麦克风和 iAP 数据从基础链路中拆开。
4. 每个关键结论能定位到源码或仓库记录；文档引用文件存在，行号不超出检出文件。
5. 用现有双屏握手记录检查实际交互顺序，尤其避免把 RECORD、仪表首帧和第二轮认证写成一个固定串行流程。

证据分三级：**S=源码直接证据；F=仓库提供的握手/测试记录；D=作者文档声明**。三者均不等于本次已实车复现。本文伪代码是对逻辑的原创概括，不是复制 Apple SDK 源码。

## 2. 发送端究竟是谁？

### 2.1 角色与方向

```text
普通接收器：
  iPhone（Apple 原生发送端，源码未公开）
      ⇄ USB 或无线网络
  DiPlay / xcertplay / LIVI（车机接收端）

Android 实验发送器：
  CarDeck / carlife-to-carplay（模拟手机角色）
      ⇄ 蓝牙引导 + Wi-Fi
  原车 CarPlay 接收器

无线转有线适配器：
  iPhone ⇄ Wi-Fi ⇄ CatPlay 接收侧
                        │ 桥接、转码/封装、控制代理
                    CatPlay 发送侧 ⇄ USB ⇄ 原车接收器
```

**socket client/server 与 CarPlay transmitter/receiver 不是同一个概念。** 手机角色也会监听邀请或蓝牙回连；车机角色也会主动发 RFCOMM 连接、输入和启动消息。iAP2 中名为 `Client` 的类不一定是手机发送端。接收器发出触摸、车辆数据，也不意味着其整体角色变成视频发送端。

### 2.2 本次新增下载及核验

都保存于 `GitHub-CarPlay-Projects`，浅克隆，不运行仓库脚本、不初始化子模块。

| 项目 | 检出 HEAD | 真实定位与边界 |
|---|---|---|
| [CarDeck](https://github.com/shaonialife/cardeck) | `503ed3730d5a9365272294b79306cea5fcce115b` | Android 无线 CarPlay 发送实验；有编码、网络、输入处理；无 USB/NCM 发送路径，认证验收存在明确省略 |
| [carlife-to-carplay](https://github.com/LSJKC/carlife-to-carplay) | `462907843a9fc071f9ba9b42a85ca3eee646e37f` | Android 手机角色发送候选；源码有 PhoneBluetooth 和 AirPlaySender，须区分 CarLife 输入适配与真正 CarPlay 输出 |
| [carlife-unified](https://github.com/My-Dev-sketch/carlife-unified) | `882c569b17c644ad4150f82efb0eb6e1013ca8ca` | 主要是 Baidu CarLife 协议及 CarPlay 风格界面；**不是证明 Apple CarPlay 发送协议的依据** |
| [CatPlay](https://github.com/catplay-labs/catplay)（此前已下载） | `fc52bac7910a07ff3b6d94712175db6013528aa9` | 有 transmitter/receiver 双角色，适配器面向车机的一侧可用于研究 USB 发送与媒体代理；不等同于 iOS 原生源码 |

没有找到可据以声称“Apple iPhone 完整原生 CarPlay 发送栈已开源”的材料。新增检索匹配以源码核验为准，不以仓库简介中的 complete、100% 或 CarPlay-style 判断互通能力。

## 3. 协议栈：不要把各层混为一谈

| 层级 | USB 分支 | 无线分支 | 功能 |
|---|---|---|---|
| 接口与网络建立 | USB 枚举、配置、bulk；CDC NCM | 蓝牙 BR/EDR RFCOMM；Wi-Fi AP / P2P 创建网络 | 获得可用字节流或 IP 连接 |
| 设备控制引导 | 项目中的 USBMUX、Lockdown、CarKit；随后 iAP2 | RFCOMM 内 iAP2 | 识别、认证、交换会话参数 |
| 数据网络 | NCM NTB → Ethernet → IPv6/TCP/UDP | Wi-Fi 接口上的 IP/TCP/UDP | 承载控制及媒体 |
| 发现与邀请 | 可有 Bonjour 和 ctrl 邀请；CatPlay 发送侧可走这一支 | Bonjour/mDNS、ctrl 邀请，或已交付端点 | 确认接收端和启动时机 |
| 会话 | HTTP/RTSP 风格请求；plist、TLV8 | 同类控制协议 | 配对、/info、SETUP、RECORD、资源控制 |
| 媒体 | 视频 TCP、实时音频 UDP 等项目路径 | 同上，但受无线网络状态影响 | 视频、音频、麦克风 |
| 运行期控制/数据 | 既有 iAP2 或具体实现的其他路径 | 可选 Wi-Fi iAP tunnel/命令携带 | HID、导航、位置、车辆数据 |

这是一组项目支持的路径，不是要求所有车都使用每一层。**P2P 是网络创建方式，iAP2 是配件协议，AirPlay 是会话/媒体体系**，三者可以串联但不是互斥的同一层协议。

### 3.1 CatPlay 实现与通用 CarPlay 说法的差异边界

Apple 的完整 CarPlay 线协议规范未公开在本次证据范围内，因此下表将“源码明确的 CatPlay 行为”与“是否偏离 Apple 规范”分开：

| 项目 | CatPlay 检出源码中的行为 | 应如何理解，而不要误写成 |
|---|---|---|
| USB 设备角色 | 使用 Linux 定制 PhoneGadget/UDC 与 role-switch 驱动，模拟手机角色接原车；这不同于 DiPlay 的 USB host 接真实 iPhone。 | 这是设备/驱动实现差异，不足以证明 iAP2 或 AirPlay 线上协议不同；也不能假设普通 Android USB API 可替代。见 §4.6。 |
| iAP2 MFi 认证验收 | phone-role CSM 收证书后发固定 20 字节测试 challenge；收到 AuthenticationResponse 后直接发 AuthenticationSucceeded，未见这里验证证书、challenge 签名或绑定身份。 | 明确是 CatPlay 当前代码的测试/不完整验收行为，不代表 Apple 手机的真实认证算法或 CarPlay 的认证规则。源码：[CatPlay phone-role CSM](GitHub-CarPlay-Projects/catplay/catplay_carplay_tx_gadget/src/carplay_client_session.rs#L719-L739)。 |
| AirPlay 配对顺序 | 当前 `Connected` 事件先启动初始 SETUP；SETUP 失败时才触发配对升级；`/auth-setup` 与直接启动配对的调用在该分支被注释。 | 与 DiPlay、握手记录等其他路径存在启动顺序差异；这是当前 CatPlay 兼容策略，不代表所有 CarPlay 设备都按此顺序或允许未加密 SETUP。见 §7.4。 |
| `/info` 版本字段 | CatPlay schema 有可选 `protocolVersion`（源码注释为 `1.0`），另有 `sourceVersion`（SDK version）及 `OSInfo`。 | 这是 CatPlay `/info` schema 的字段，不等于 CarPlay 全局协商版本号；`RTSP/1.0` 也只是控制报文语法标记。源码：[InfoMessageResponse](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/msg/info.rs#L65-L73)。 |
| 流类型/能力 | CatPlay 活跃枚举含 96、100–102、110；103、111、部分辅助/冗余流在“Modern CarPlay”注释块中未启用。 | 表示所查版本实现/声明的能力子集，不证明这些流类型不属于 CarPlay 体系，也不证明 CatPlay 完成副屏、缓冲音频或现代扩展。源码：[StreamType](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/msg/streams.rs#L3-L25)。 |
| event 命令集合 | CatPlay `CommandType` 当前只解析列出的命令；未知名字返回 `UnknownCommand`，event server 对其回 `501 Not Implemented`。 | 是命令覆盖度差异，不是另一套通用命令码表；不能把未实现的命令解读为车机不会发送。源码：[命令枚举/解析](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/msg/commands/command_types.rs#L10-L35)、[未知命令响应](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/events/events_server.rs#L72-L78)。 |
| 屏幕帧格式 | CatPlay 与 DiPlay 所查实现都使用 128-byte `ScreenFrameHeader`，小端 body length 和 opcode。 | 此处没有观察到两者格式差异；但“两个开源项目一致”仍不等于 Apple 规范已完整确认。源码：[CatPlay ScreenFrameHeader](GitHub-CarPlay-Projects/catplay/carplay/catplay_carplay/src/screen/screen_frame.rs#L98-L149)。 |
| 双角色适配 | CatPlay 适配器把接收侧内容转成内部 ScreenChannel/Modes/Command/SetupAudio，再面向另一端重新 SETUP、代理媒体。 | 是代理/转换后的两段会话，不是手机与车机间对每个字节、端口、密钥和资源状态都透明的直通链路。见 §10。 |

**结论用语：**能由源码确认的是“CatPlay 当前实现与某个公开实现/抓包记录不同”或“CatPlay 当前能力有限”；没有 Apple 规范或足够互操作证据时，不写成“CatPlay 协议与 CarPlay 不兼容/违反标准”。

## 4. USB：从插线到会话启动（CatPlay 发送侧为主，DiPlay 作反向对照）

**阅读顺序提示：**本章主角是 CatPlay 的手机角色 USB gadget；其端到端状态流见 §4.6。§4.1–4.5 展示的是 DiPlay 作为 USB host 连接真实 iPhone 的反向接收流程，只用于对照层次与报文，不是 CatPlay 的实际启动顺序，不能把两条流程拼成一套。

主入口：[CarPlayController.runStack，2244–2478 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/orchestration/CarPlayController.kt#L2244-L2478)。这是 DiPlay 作为 USB host 与 iPhone 交互的路径；不能照抄为 CarDeck 的 USB 实现，因为后者没有该路径。

### 4.1 USB 发现、模式切换及接口认领

| 步骤 | 发起方 → 对端 | 协议/动作 | 结果及下一步 |
|---|---|---|---|
| U1 | 系统 → DiPlay | USB attach；筛选配置允许的 Apple VID/PID；申请 Android USB 权限 | 权限拒绝或设备不存在则不能进入协议 |
| U2 | DiPlay → iPhone | 项目使用 vendor IN 请求：`bmRequestType=0xC0`、`bRequest=0x52`、value 0、index 4 | 可能触发重新枚举；不是所有设备都必须再次执行 |
| U3 | iPhone → 系统 | USB detach/attach 或返回新配置 | 必须重新打开新设备对象，旧连接不能继续用 |
| U4 | DiPlay → iPhone | 找到 CarPlay/USBMUX 配置，setConfiguration，claim interface，选择 bulk 端点 | 按实际描述符发现；历史值配置 6、bulk 0x04/0x85 不应硬当所有手机标准 |
| U5 | DiPlay → iPhone | 发现并打开 CDC NCM 控制/数据接口 | 创建独立网络通道，不是把显示帧直接写进任意 USB 端点 |

证据：[IphoneUsbHost，169–285 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/IphoneUsbHost.kt#L169-L285)，[请求常量，408–414 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/IphoneUsbHost.kt#L408-L414)，[NcmUsbBridge.open，444–505 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/NcmUsbBridge.kt#L444-L505)。USB 的总线枚举和底层 token/handshake 由操作系统 USB host controller 完成，Java 源码并不逐包实现这些硬件事务。

### 4.2 USBMUX：先建立服务字节通道

DiPlay 的 USBMUX host 先发送版本消息，等待版本响应，再以复用的 TCP 风格包建立逻辑连接。源码中 `USBMUX_VERSION=2`，Lockdown 端口为 62078。

```text
DiPlay                                  iPhone
   ─── USBMUX version request ───────────►
   ◄── USBMUX version response ───────────
   ─── logical TCP SYN (dst 62078) ──────►
   ◄── SYN+ACK ───────────────────────────
   ─── ACK ─────────────────────────────►
   ⇄   Lockdown plist messages
```

这里的 TCP 风格流封装在 USBMUX 中，**不等同于 NCM 网卡上的普通 IP/TCP 连接**。版本交换、连接和读线程证据：[Iap2UsbMuxHost，38–148 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2UsbMuxHost.kt#L38-L148)，[SYN/ACK 状态，430–520 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2UsbMuxHost.kt#L430-L520)。

### 4.3 Lockdown 配对、TLS、CarKit 服务

1. 有保存配对记录则尝试复用；没有则新建。
2. `LockdownPairingClient` 读取设备信息/公钥等，生成配对记录并发 `Pair`；等待用户信任或处理错误。源码也有可选 `SetValue` 设置，不应写成每次必须发生的固定包。
3. 连接 Lockdown，发 `StartSession`，携带 `HostID`、`SystemBUID` 等。
4. 响应要求 `EnableSessionSSL=true`，然后在该逻辑服务流内进行 TLS 握手。
5. 在加密的 Lockdown 流内发 `StartService(Service=com.apple.carkit.service)`。
6. 响应提供实际 `Port` 和可选 `EnableServiceSSL`；重新通过 USBMUX 连接该端口，必要时再次 TLS。
7. 保持创建服务的 Lockdown 会话存活，交给 iAP2 链路处理。
8. 若旧配对记录被明确拒绝，清除并重新配对，而不是继续用失效凭据。

证据：[LockdownPairingClient，27–180 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/LockdownPairingClient.kt#L27-L180)，[LockdownCarKitClient，24–108 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/LockdownCarKitClient.kt#L24-L108)。用户信任配对、MFi 配件认证和 AirPlay 长期身份配对是**三个不同层次的状态**。

### 4.4 iAP2 链路与配件控制

CarKit 提供字节流之后，再启动 iAP2 detection/SYN/ACK、CSM 识别及认证。接收侧等待手机 `StartIdentification`，交互见第 6 节。

`Iap2WiredControlClient.run` 的顺序是：

```text
identify()
  → mfi.run()
  → powerSourceUpdate()
  → update subscriptions
  → 等待 0x4300 CarPlayAvailability
  → 发送 0x4301 CarPlayStartSession
  → 持续接收导航/位置/车辆状态请求
```

`0x4301` 携带有线 IPv6 地址、AirPlay 接收端实际端口、身份公钥、版本等；它**并不自己打开媒体 socket**。网络 listener 要先可用，手机收到端点后才能主动建立 AirPlay 控制连接。证据：[Iap2WiredControlClient，23–130 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WiredControlClient.kt#L23-L130)，[构建端点消息，173–185 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WiredControlClient.kt#L173-L185)。

### 4.5 NCM 如何承载媒体

```text
AirPlay/RTSP TCP 或音频 UDP
     ↕ IPv6 packet
Android VPN/TUN（项目适配，不是 CarPlay 必须要求 VPN）
     ↕ Ethernet II frame
CDC NCM NTB / Datagram
     ↕ USB bulk
iPhone 网络接口
```

`NcmUsbBridge` 负责 NTB 数据块的读写、分段/聚合及 bulk 收发；`Ipv6NcmBridge` 去除/恢复 Ethernet 头，把 IPv6 包接到 TUN，处理邻居链路层地址相关适配。不能把 NCM NTB、iAP2 CSM 和 H.264 NAL 当成同一种帧。

证据：[NcmUsbBridge](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/NcmUsbBridge.kt#L59-L90)，[Ipv6NcmBridge，16–132 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/Ipv6NcmBridge.kt#L16-L132)。网络桥接和服务线程可能并行启动；`runStack` 的函数顺序不能证明线路上每个包严格串行。

### 4.6 真正的 USB 发送侧：CatPlay 的不同分支

**【CatPlay 实现差异：设备角色/驱动】**前面的 DiPlay 是 USB host 接收器连接真实 iPhone 的流程。CatPlay 面向原车的发送侧不能简单倒转前面的箭头：它使用定制 Linux 手机 gadget/UDC 驱动，并处理 USB role switch。这是硬件/驱动栈与运行角色差异；公开证据不足以据此断言其 iAP2/AirPlay wire format 与 Apple 不同。

源码状态流程：

```text
创建 PhoneGadget、绑定 UDC
  → GadgetStarted / ReceivedEnable
  → 收到 RoleSwitch（或测试用 pinned 分支）
  → WaitingForAccessory / DetectedAccessory
  → 建立 iAP2 CSM 与手机角色会话
  → ConfiguringNcm：配置手机侧 IPv6 link-local
  → WaitingForStableMulticast：确认 mDNS IPv6 可用
  → CarPlaySession：接口和地址就绪
  → 发布 ctrl → 收邀请 → AirPlayTransmitterBootstrap
  → SETUP / 视频与音频发送
```

其 `PhoneGadgetDriver` 通过 `/sys/class/iphone`、UDC 状态及 iAP2 设备节点控制定制内核接口；不是普通 Android `UsbManager` 可以直接替代。所查源码显示 `ReceivedRoleSwitch` 等驱动状态与后续 NCM 配置，但本报告没有取得所有内核 EP0 请求的完整线上逐包证据，因此**不伪造 role-switch 控制包字节或断言所有车机都用这套顺序**。固定测试角色 pinned 也不是量产手机的普遍流程。

证据：[CarPlayPhoneGadget 状态](GitHub-CarPlay-Projects/catplay/usb/catplay_iap2_usb_host/src/carplay_phone_gadget.rs#L68-L89)，[role-switch 到 NCM](GitHub-CarPlay-Projects/catplay/usb/catplay_iap2_usb_host/src/carplay_phone_gadget.rs#L299-L437)，[定制驱动接口](GitHub-CarPlay-Projects/catplay/usb/catplay_iap2_usb_host/src/phone_gadget_driver.rs#L72-L193)，[发送侧入口](GitHub-CarPlay-Projects/catplay/catplay_carplay_tx_gadget/src/client.rs#L26-L95)。

这也解释了为什么 Android sender APK 有 Wi-Fi 视频发送代码，并不意味着插 USB 线就能成为原车认可的手机设备。USB 主从角色、UDC 驱动、角色切换、服务握手和网络承载都是额外前提。

## 5. 无线：蓝牙引导、入网、邀请及运行期切换

### 5.1 准备网络，不等于已经连接 iPhone

DiPlay 有四种网络后端：Wi-Fi P2P、LocalOnlyHotspot、车机热点、现有 Wi-Fi/同局域网。选择一个可用后端并取得实际 SSID、信道、地址和接口，先建立 AirPlay listener 和 Bonjour 服务，随后进行 RFCOMM iAP2 控制。

**不能推断 iPhone 必然参与 Wi-Fi Direct 的 P2P discovery/GO negotiation。** 源码证明的是 Android 用 `WifiP2pManager.createGroup()` 创建 Group Owner 网络，检查 `isGroupOwner`、读取口令和接口。手机收到 Wi-Fi 参数后如何完成 802.11 关联、认证、IP 获取，属于系统 Wi-Fi 栈；此项目没有逐包实现完整 iPhone P2P 栈。DHCP、IPv6 邻居发现等实际过程需要抓包确认，不可一律假设仅 IPv4/DHCP。

证据：[WirelessHotspotBackend](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/WirelessHotspotManager.kt#L7-L37)，[P2P createGroup](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/WifiP2pGroupManager.kt#L210-L252)，[读取 GO 配置](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/WifiP2pGroupManager.kt#L524-L580)，[无线总管](DiPlay/shared/src/main/java/com/shilapi/xcertplay/orchestration/CarPlayController.kt#L1304-L1557)。

### 5.2 蓝牙配对与 RFCOMM

- 首次蓝牙配对、系统提示和用户授权属于前提；DiPlay 从已配对设备选择目标，不证明每次会自动完成首次配对。
- 当前 DiPlay 连接手机的 iAP2 RFCOMM 服务，UUID 为 `00000000-deca-fade-deca-deafdecacafe`。
- 获取可靠的 input/output stream 后，由读线程驱动字节流；`socket.isConnected=true` 不是 iAP2 同步成功。
- CarDeck 支持出站连接配件服务，也支持监听手机服务让车机回连；**TCP/蓝牙监听方向不会改变它的手机协议角色**。
- 这里是经典蓝牙 RFCOMM 路径，不能写成“CarPlay 的视频经 BLE GATT 传输”。

证据：[BluetoothRfcommDuplexStream，26–99 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/BluetoothRfcommDuplexStream.kt#L26-L99)，[无线 RFCOMM 连接](DiPlay/shared/src/main/java/com/shilapi/xcertplay/orchestration/CarPlayController.kt#L1509-L1557)。

### 5.3 iAP2 无线启动消息

下表是接收器与手机角色之间的交互，不是强制唯一顺序。

| 消息/事件 | 方向 | 参数及作用 |
|---|---|---|
| 识别和 MFi | 手机 ⇄ 接收器 | 第 6 节：配件身份与能力 |
| 订阅状态 | 接收器 → 手机 | 订阅设备及无线可用信息 |
| `0x5702` RequestAccessoryWiFiConfiguration | 手机 → 接收器 | 请求 Wi-Fi 信息 |
| `0x5703` AccessoryWiFiConfiguration | 接收器 → 手机 | SSID、口令、安全类型、信道，可选 AP BSSID |
| `0x4E0D` WirelessCarPlayUpdate | 手机 → 接收器 | 无线可用状态 |
| `0x4E0E` DeviceTransportIdentifier | 手机 → 接收器 | 传输身份；DiPlay 可据此再发一次 Wi-Fi 配置 |
| `0x4300` CarPlayAvailability | 手机 → 接收器 | 有线/无线可用信息 |
| `0x4301` CarPlayStartSession | 接收器 → 手机 | 无线参数及 AirPlay 地址、端口、身份 |
| Wi-Fi 入网、IP 可达 | 系统网络栈 | 与服务启动并发，不能仅以 AP 创建回调认定已关联 |
| Bonjour 或 ctrl 邀请 | 双方具体路径相关 | 发现服务、触发发送侧连接 |
| AirPlay TCP 建立 | 发送侧 → 接收侧 | 进入第 7 节 |

证据：[Iap2WirelessControlClient，119–238 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WirelessControlClient.kt#L119-L238)，[Wi-Fi 和会话端点构建](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WirelessControlClient.kt#L251-L285)。配置重复请求有限额、阶段和超时策略；不能把重发写成一个无限循环，或误认为第二个 5703 是另一条媒体流。

### 5.4 Bonjour 与控制邀请

DiPlay 发布/处理 `_airplay._tcp` 和 `_carplay-ctrl._tcp`，在选定 Wi-Fi 接口和地址族上做服务发现。这里使用的 DNS-SD/mDNS 是网络发现层；不是屏幕帧协议。

另一常见分支：**发送端也发布 ctrl 服务**，接收器向它请求 `GET /ctrl-int/1/connect`，发送端据邀请和已发现的接收器信息主动连接 AirPlay 端点。CarDeck 和 CatPlay 均有此类路径。不要把“手机监听邀请”误写成“车机向手机推视频”。

证据：[CarPlayBonjour，293–306 行](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/CarPlayBonjour.kt#L293-L306)，[服务类型常量](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/CarPlayBonjour.kt#L666-L667)，[CatPlay 邀请状态机](GitHub-CarPlay-Projects/catplay/catplay_carplay_tx_gadget/src/client.rs#L300-L346)，[CarDeck 邀请处理](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/net/CarPlayCtrlAdvertiser.kt#L260-L281)。

### 5.5 蓝牙 → Wi-Fi iAP 交接

1. AirPlay `SETUP` 可申请 `type=130` 的 iAP 数据流。
2. 接收侧检查 `clientTypeUUID`、`seed`，建立实际数据通道。
3. 数据包中取出 iAP 字节，再跑该运行期控制会话；可能再次识别和认证。
4. 手机发 `disableBluetooth` 等控制命令。
5. DiPlay 需同时看到“手机请求交接”和“无线 tunnel ready”才完成交接；收到命令就立即断蓝牙可能造成启动失败。
6. tunnel 未就绪时有看门狗/回退，不能把所有车都强制套成只剩 Wi-Fi 的状态。

证据：[建立 tunnel](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/CarPlayMediaEngine.kt#L379-L427)，[交接条件与生命周期](DiPlay/shared/src/main/java/com/shilapi/xcertplay/orchestration/CarPlayController.kt#L1812-L1897)。

## 6. iAP2：链路握手、CSM 与 MFi 每次交互

### 6.1 Link 层和 CSM 层不同

DiPlay 实现的 detection marker 是 `FF 55 02 00 EE 10`。进入同步后，用 `FF 5A` 开头的链路包交换同步参数和 ACK。SYN 的载荷含版本、窗口、最大包长、重传/ACK 定时及可用 session 表。

```text
字节流接通
  → marker 交换（发起/响应方式因角色与 profile 不同）
  → 本端 SYN、接收对端 SYN 参数
  → ACK 确认及 NORMAL/writable
  → 在协商的 control session 中承载 CSM
  → 后续 ACK、重传、窗口管理持续运行
```

不能将 iAP2 SYN/ACK 当成 TCP SYN/ACK。DiPlay Link 包有 9 字节 header：marker 两字节、u16 长度、flags、sequence、ack、session、header checksum；有载荷时再有 payload checksum。CSM 则是大端 `40 40 | u16 总长 | u16 messageId | body`，**没有自己的 checksum**，body 参数为 `u16 长度 | u16 parameterId | value`，参数 ID 可以重复，不能随意转换为 map。

DiPlay 的当前 link control session 为 10；其他发送器可按协商采用不同 session，不应硬编码为所有设备相同。链路可分片，transport 一次 read 不等于一条 CSM。

证据：[Link 启动与解析](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2LinkEngine.kt#L169-L200)，[同步和 ACK](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2LinkEngine.kt#L264-L370)，[常量与 header](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2LinkEngine.kt#L644-L679)，[CSM framer](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/wire/Iap2CsmFramer.kt#L1-L51)，[参数集合](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/wire/Iap2Wire.kt#L5-L115)。

### 6.2 识别与认证消息方向

| 次序 | 发送方 → 接收方 | ID | 接收器动作 / 内容 |
|---:|---|---:|---|
| I1 | 手机角色 → 配件 | `0x1D00` | StartIdentification |
| I2 | 配件 → 手机角色 | `0x1D01` | 配件名称、型号、能力、发送/接收消息清单、传输信息 |
| I3 | 手机角色 → 配件 | `0x1D02` / `0x1D03` | 接受或拒绝；拒绝可能导致可选能力裁减重试 |
| I4 | 手机角色 → 配件 | `0xAA00` | 请求认证证书 |
| I5 | 配件 → 手机角色 | `0xAA01` | 证书/认证类型对应的载荷 |
| I6 | 手机角色 → 配件 | `0xAA02` | challenge 参数 |
| I7 | 配件 → 手机角色 | `0xAA03` | 芯片、有效身份或认证服务签名响应 |
| I8 | 手机角色 → 配件 | `0xAA05` / `0xAA04` | 认证成功或失败 |
| I9 | 双方按能力 | 状态/订阅等 | 电源、媒体、无线可用、后续会话启动 |

DiPlay 接收侧证据：[Identification.exchange](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L197-L235)，[MFi exchange](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L19-L76)。

**【CatPlay/CarDeck 的认证实现限制】**CarDeck 明确跳过配件证书及挑战签名校验，甚至挑战超时后也可能继续报告成功；这只能证明消息流实现，不证明配件身份经过正确验收。CatPlay 的所查 phone-role CSM 分支也在收证书后发送固定测试 challenge，收到响应后直接发成功；不能把它写成 Apple iPhone 的真实密码学校验实现，也不能把这项测试行为当作 CarPlay 协议的认证定义。

证据：[CarDeck 发送角色认证处理](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L199-L235)，[挑战回退](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L598-L681)，[CatPlay phone-role CSM](GitHub-CarPlay-Projects/catplay/catplay_carplay_tx_gadget/src/carplay_client_session.rs#L685-L738)。本文不提供绕过真实 Apple 验证或认证材料的操作方案。

