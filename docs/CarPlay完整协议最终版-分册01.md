# Apple CarPlay 协议说明（分册 01）

[返回目录](CarPlay完整协议最终版.md) · [下一册](CarPlay完整协议最终版-分册02.md)

# Apple CarPlay 协议说明

> 范围：设备接入、iAP2 控制、网络发现、配对认证、RTSP 会话、音视频/数据通道、输入与车辆事件、生命周期。

## 目录与阅读路径

- **第一部分：范围与完整流程** — [1. 协议约定](CarPlay完整协议最终版-分册01.md#sec-01)、[2. 角色与分层](CarPlay完整协议最终版-分册01.md#sec-02)、[3. 完整交互流程](CarPlay完整协议最终版-分册01.md#sec-03)。
- **第二部分：接入与 iAP2** — [4. USB 接入](CarPlay完整协议最终版-分册01.md#sec-04)、[5. 无线接入](CarPlay完整协议最终版-分册02.md#sec-05)、[6. iAP2 控制](CarPlay完整协议最终版-分册02.md#sec-06)。
- **第三部分：认证与会话控制** — [7. 身份与加密](CarPlay完整协议最终版-分册02.md#sec-07)、[8. RTSP、请求头与能力协商](CarPlay完整协议最终版-分册03.md#sec-08)。
- **第四部分：显示与数据通道** — [9. UI 区域和流类型](CarPlay完整协议最终版-分册03.md#sec-09)、[10. 视频、音频、Timing 与数据流](CarPlay完整协议最终版-分册03.md#sec-10)。
- **第五部分：运行期交互与退出** — [11. 输入、语音与车辆事件](CarPlay完整协议最终版-分册03.md#sec-11)、[12. 控制码命名空间](CarPlay完整协议最终版-分册03.md#sec-12)、[13. 暂停、恢复与退出](CarPlay完整协议最终版-分册03.md#sec-13)。
- **第六部分：协议分支与错误处理** — [14. 分支与兼容](CarPlay完整协议最终版-分册04.md#sec-14)、[15. 消息与错误](CarPlay完整协议最终版-分册04.md#sec-15)。

连接节点见第 3.7 节 N00–N10；请求头见第 8.5 节，认证状态见第 7 章。

## 第一部分：范围与完整交互流程

明确协议角色与分层，再按状态节点建立和运行会话。

<a id="sec-01"></a>

### 1. 适用范围与协议约定

#### 1.1 协议范围

本文描述 CarPlay 手机端与车机端之间的设备接入、iAP2 控制、网络发现、配对认证、RTSP 会话、显示与音频数据、输入事件及退出流程。

连接方式分为 USB 与无线；认证、音频、显示及数据通道可采用不同 profile。可选功能必须由双方能力、当前会话状态和对应 profile 共同决定，不能仅按设备名称、一个版本字段或成功状态码启用。

#### 1.2 角色、方向与编号

- 手机/发送端生成屏幕和多数下行媒体，接收输入、资源状态及麦克风音频。
- 车机/配件端提供显示、音频输出、输入设备和接入能力。
- 本文的手机 → 车机、车机 → 手机是业务方向，不等于 TCP client/server 或 USB host/device 角色。
- iAP2 message ID、参数 ID、session ID、RTSP CSeq、stream type、RTP sequence 与媒体 opcode 各有独立命名空间。

#### 1.3 能力与运行状态

能力声明、能力接受、端口分配、数据连接、有效首包、解码输出与操作执行是不同状态。认证必须检查适用的证书、proof、签名或 AEAD tag；成功响应不能替代这些检查。

<a id="sec-02"></a>

### 2. 角色与整体架构

- **手机/发送端**：通常生成 CarPlay UI 的屏幕和音频内容，并接收车机输入、资源状态和车辆/导航数据。
- **车机/配件/接收端**：发现并协商手机、提供显示/音频/输入能力，接收媒体，并可能向手机发送触摸、控制命令、车辆信息等。
- **代理/转换设备**：可在两段独立连接间转发或转换媒体与控制。代理两侧可能有不同的身份、网络、端口、密钥、时钟与流协商，不能假设为字节级透明桥接。

```text
有线（常见接收端视角）
USB 枚举 → USBMUX/Lockdown 服务访问 → iAP2 控制/识别
                                      └→ USB NCM 网络接口 → IPv6/TCP/UDP
无线（典型分层，不是唯一拓扑）
蓝牙发现/配对/RFCOMM 上的 iAP2 引导 → Wi-Fi 网络建立/交接 → IP/TCP/UDP

网络承载上的会话
发现/邀请 → AirPlay/RTSP 风格控制 → 配对/认证（依分支）→ /info、SETUP
  → 动态端口上的视频/音频/数据流 + 双向事件/命令 + 生命周期管理
```

**不要把这些名词当同一层：** USBMUX 不是 iAP2；NCM 不是 CSM；P2P 是无线网络建立方式，不是 iAP2；AirPlay/RTSP 会话不是视频帧；iAP2 endpoint、RTSP 命令字符串、Stream type 和媒体帧 opcode 也各有自己的命名空间。

<a id="sec-03"></a>

### 3. 端到端交互流程：从接入到退出

会话按接入、控制、认证、能力、数据和运行状态推进。USB 与无线的前置流程不同；配对、RECORD、流 SETUP 和运行期 iAP2 控制可以根据 profile 与设备状态交错，流程图表示逻辑交互，而不是所有设备统一的逐包顺序。

#### 3.1 总体状态推进

```text
未连接
  → 物理/无线链路可用
  → iAP2 Link + CSM 身份/能力交换（适用时）
  → 网络可达 + 接收端控制端点已知
  → AirPlay 控制会话已建立
  → 必要的配对/身份验证完成
  → /info 能力交集已确定
  → event/timing 与所需数据流已建立
  → RECORD/资源状态允许呈现
  → 首个有效配置与媒体帧/音频包
  → 交互运行、资源变化、暂停恢复
  → TEARDOWN/断链并清理状态
```

各状态独立维护。比如 `0x4301` 交付网络端点不代表 AirPlay 已连接；RTSP SETUP 成功不代表数据 socket 已连；socket 已连也不代表首帧已解码或画面已呈现。

#### 3.2 有线前置流程（USB 接收端视角）

```mermaid
sequenceDiagram
    participant P as iPhone/发送端
    participant U as USB与Lockdown
    participant I as iAP2控制
    participant N as NCM/IP网络
    participant R as AirPlay控制端
    U->>P: USB枚举与接口配置
    U->>P: USBMUX逻辑连接，访问Lockdown服务
    opt 首次配对或信任状态失效
        U->>P: Lockdown配对/信任交互
        P-->>U: 配对结果；建立所需受保护服务会话
    end
    U->>I: 启动CarKit服务字节流
    I->>P: iAP2 Link detection / SYN协商
    P-->>I: ACK与Link可传输状态
    P->>I: StartIdentification
    I-->>P: IdentificationInformation
    P->>I: IdentificationAccepted
    opt 当前profile要求iAP2配件认证
        P->>I: 请求配件证书 (0xAA00)
        I-->>P: 配件证书 (0xAA01)
        P->>I: challenge / 请求签名响应 (0xAA02)
        I-->>P: 配件签名响应 (0xAA03)
        P->>I: 认证通过 (0xAA05) 或失败 (0xAA04)
    end
    I->>N: 配置或启用USB NCM网络
    N-->>I: 网络地址/路由就绪
    P->>I: CarPlayAvailability (0x4300)
    I-->>P: CarPlayStartSession (0x4301)，交付地址/端口等
    P->>R: 通过NCM上的IP连接控制端点
```

图中为常见依赖关系，不承诺 NCM 配置一定在 CSM 全部消息之后；网络桥接与 iAP2 控制可以并行准备。USBMUX、Lockdown、CarKit/iAP2 与 NCM 是不同承载/协议层。`0x4300/0x4301` 是会话可用/启动交互，不是视频流开关。

#### 3.3 无线前置流程（蓝牙引导、Wi-Fi 承载）

```mermaid
sequenceDiagram
    participant P as iPhone/发送端
    participant B as 蓝牙/RFCOMM
    participant I as iAP2控制
    participant W as Wi-Fi接收端/网络
    participant R as AirPlay控制端
    P->>B: 发现/配对或重连，建立RFCOMM
    B->>I: 建立iAP2 Link与CSM
    P->>I: Identification / 认证 / 能力交换（按profile）
    P->>I: RequestAccessoryWiFiConfigurationInformation (0x5702)
    I-->>P: AccessoryWiFiConfigurationInformation (0x5703)
    opt 配件请求手机侧Wi-Fi信息
        I->>P: RequestWiFiInformation (0x5700)
        P-->>I: WiFiInformation (0x5701)
    end
    I->>W: 网络参数/交接状态交换
    P->>W: 关联P2P group、热点或已存在WLAN
    W-->>P: IP地址、路由及控制端点可达
    W-->>P: 服务发现结果或已交付控制端点（可选路径）
    P->>R: 建立AirPlay控制连接
```

`0x5700–0x5703` 的方向与内容按对应 schema 解析。蓝牙认证、iAP2 MFi 认证、Wi-Fi 关联、AirPlay pairing 是不同状态；无线拓扑不能只从收到某个 Wi-Fi 参数消息推断。服务发现、网络关联、地址配置与端点交付可能并行或先后不同。

#### 3.4 共同会话：配对、能力、控制与媒体

下图展示逻辑交互。`pair-setup` 通常只在建立长期配对关系时需要，`pair-verify` 使用已有配对关系；`/auth-setup` 是另外的条件分支，并非每次必发。每个 SETUP 的响应端口都应取实际响应值。

```mermaid
sequenceDiagram
    participant P as iPhone/发送端
    participant C as 车机/接收端控制服务
    participant E as Event TCP端口
    participant T as Timing UDP端口
    participant V as 视频dataPort
    participant A as 音频dataPort
    participant D as DataStream端口
    P->>C: 建立控制TCP连接；OPTIONS/会话请求（依profile）
    opt 首次长期配对
        loop 三轮请求/响应，TLV状态M1至M6（所示分支）
            P->>C: POST /pair-setup，TLV8 state与proof/身份材料
            C-->>P: state、salt/公开参数、proof或配对结果
        end
    end
    opt 已保存配对关系需要当前会话身份验证
        loop 两轮请求/响应，TLV状态M1至M4（所示分支）
            P->>C: POST /pair-verify，临时公钥/加密身份消息
            C-->>P: 临时公钥、签名验证结果/响应
        end
    end
    opt 当前认证分支要求
        P->>C: /auth-setup或其他profile认证请求
        C-->>P: 认证材料；双方按证书/签名规则验证
    end
    P->>C: 初始SETUP（设备、session、时钟、features）
    C-->>P: enabledFeatures、event/timing/keep-alive等实际参数
    P->>C: GET /info
    C-->>P: displays、HID、audioFormats及能力
    P->>E: 按返回端口建立Event TCP连接
    P->>T: 按协商端口进行Timing UDP交换
    T-->>P: Timing响应/时钟同步信息
    opt CarPlay运行数据需要iAP2 tunnel
        P->>C: SETUP streams=[type 130, UUID/profile]
        C-->>P: stream ID与实际dataPort/参数
        opt 该profile接受并提供独立dataPort
            P->>D: 按该profile建立数据TCP连接
            D-->>P: 按对应内层格式收发数据（方向依profile）
        end
    end
    opt RECORD在当前profile/时点需要
        P->>C: RECORD / 激活会话或资源
        C-->>P: 成功状态
    end
    loop 每个已选显示目标（主屏110，可选副屏111等）
        P->>C: SETUP display stream（UUID、connection ID、codec等）
        C-->>P: stream ID、实际dataPort、协商参数
        P->>V: TCP连接dataPort
        P->>V: codec config（例如avcC/hvcC）
        P->>V: 加密视频帧/关键帧及后续帧
    end
    loop 每个已协商音频用途
        P->>C: SETUP audio stream（audioType/Format/方向/input）
        C-->>P: 实际data/control端口与参数
        opt 手机到车机的下行流
            P->>A: 按协商的TCP/UDP/RTP路径发送音乐/通话等音频
        end
        opt 车机到手机的输入流
            A->>P: 按协商路径发送麦克风音频
        end
    end
    C->>E: 触摸/旋钮HID、媒体/资源/状态事件
    E->>P: 事件帧或命令（依连接与profile）
    P->>E: 必要的响应、模式/状态更新
    P->>C: TEARDOWN（单流或会话）
    C-->>P: 释放结果；双方清理端口、密钥、计数器和订阅
```

接收方按具体 RTSP 方法、控制端口和 event framing 解析；上图对 `OPTIONS`、认证及 `RECORD` 采用概念表达，不规定固定 URL、端口或必经顺序。对视频而言，控制响应中的 `dataPort` 是下一步 TCP 连接目标；音频则按 SETUP 响应可能使用 UDP/RTP 与独立控制/时钟端口。音频输入流方向与音乐下行方向相反。

#### 3.5 连接分支与阶段顺序

- USB 路径先建立可用的设备服务与 NCM 网络；无线路径通过蓝牙/iAP2 引导和 Wi-Fi 接入取得可达控制端点。
- 首次建立长期身份与使用已有配对身份是不同状态；按当前认证分支选择 Pair-Setup、Pair-Verify 或配件认证流程。
- 初始 SETUP 与 /info 的顺序遵循控制服务状态机；能力查询完成后仍需逐流 SETUP。
- RECORD 与显示/音频 SETUP 的相对时点由当前 profile 决定；不得将 RECORD 成功等同于首帧或音频已输出。
- 主屏与可选副屏独立协商，不规定副屏必须先于主屏建立。
- 运行期数据通道上的控制/认证可以与媒体交错；各认证状态与对应连接的授权作用域分开维护。

#### 3.6 车机操作回到手机的交互路径

1. **触摸/旋钮**：车机根据已协商 HID descriptor/report ID 生成输入报告，经 HID/event 路径送至手机；手机按坐标范围、旋转、安全区和当前显示目标映射，执行后续 UI 输入。报告被接收不等于 UI 已执行成功。

2. **媒体/语音/模式**：车机可经 iAP2 endpoint、RTSP event/control 命令或 HID usage 发送操作；手机依据消息命名空间与当前会话状态处理并回报状态。`requestSiri` 一类控制动作不代表麦克风流已建立；麦克风需独立音频 SETUP。

3. **显示/资源变化**：资源归属或应用模式变化可引发模式消息，以及对应流暂停、重配或释放；只有实际协商变化才重建相关流，不要收到一般状态通知就重启全部媒体。

4. **导航/车辆信息**：路线、转向、媒体元数据、车辆状态按已订阅 endpoint/profile 单独流动；仪表/HUD 是否呈现取决于车机能力和接入 API，不由收到任意数据自动保证。

暂停、恢复与退出的状态清理见第 13 章。

#### 3.7 流程节点与状态转换条件

以下编号是本文的诊断节点，不是协议 opcode、iAP2 ID 或 RTSP CSeq。节点描述逻辑条件，不是强制逐包顺序；认证适用性由连接分支决定。iAP2 配件认证可发生在 N01，AirPlay 认证依赖控制连接；N04 用于登记各验证状态，不规定所有认证都发生在 N03 之后。运行期 tunnel 认证可与媒体阶段并行。

| 节点 | 前置条件与交互 | 手机端处理 | 车机端处理 | 完成条件与状态边界 |
|---|---|---|---|---|
| N00 接入 | USB 可用，或蓝牙/Wi-Fi 接入可用 | 选择正确接口、角色和连接对象 | 提供对应 USB/无线服务 | 底层链路可用；CarPlay 会话尚未成立 |
| N01 iAP2 | 对应服务字节流已就绪；进行 Link/CSM（适用时） | 按角色处理同步与能力交换 | 提供身份、传输和消息能力 | Link 与控制 session 可传输；不等于网络已连 |
| N02 网络与端点 | NCM 或 Wi-Fi 路径就绪；发现/邀请或交付地址 | 验证目标地址、路由、接口和端口 | 提供可达 listener/端点 | 控制端点可达；Wi-Fi 参数本身不证明拓扑 |
| N03 控制连接 | 地址/端口已知；建立控制 TCP | 建立请求/响应匹配与分帧 | 接收并解析控制请求 | TCP 与 RTSP 事务有效；不等于身份可信 |
| N04 条件认证 | 当前分支要求配对、验证或配件认证 | 验证所需 proof/签名/身份，维护本端密钥状态 | 验证所需身份材料并维护对端配对状态 | 仅记实际完成的验证项；成功状态码不能替代密码学验证 |
| N05 会话能力 | 初始 SETUP、/info（顺序依 profile） | 选取显示/音频/HID 能力交集 | 返回支持能力、已启用能力及会话参数 | 能力已确定；流 socket 尚可能未创建 |
| N06 辅助通道 | 按协商建立 Event、Timing，及所需数据流 | 按 TCP/UDP 及各通道密钥规则连接/交换 | 提供对应端口和 handler | 分别维护 Event/Timing/tunnel 的就绪状态 |
| N07 媒体协商 | 各显示/音频用途独立 SETUP | 提交 UUID、connection ID、方向与格式 | 检查能力交集，分配实际端口 | SETUP 接受；不等于首包/首帧有效 |
| N08 激活与输出 | 当前分支所需 RECORD/资源状态成立，媒体配置有效 | 发有效配置与视频；按方向收发音频 | 解密、解码和呈现；按方向提供麦克风 | 分别处理首包、首帧、显示输出与音频输出状态；N07/N08 可交错 |
| N09 交互运行 | 对应输入/命令/订阅能力已启用 | 解码 HID/命令/元数据，执行并更新状态 | 发送输入和资源变化，消费状态/元数据 | 收到操作不等于执行成功；控制与数据并行 |
| N10 退出/恢复 | 单流停止、全会话退出、超时或断链 | 按作用域释放/重建状态 | 按作用域释放/重建状态 | 已释放作用域内无残留 socket/临时密钥/旧计数器；正常 TEARDOWN 不是清理的唯一入口 |

## 第二部分：设备接入、网络与 iAP2 控制

USB 与无线使用不同前置路径；iAP2 控制和 IP 数据分别处理。

<a id="sec-04"></a>

### 4. USB 接入：从总线到媒体网络

#### 4.1 接收端连接真实手机的常见层次

1. **枚举与接口发现**：USB host 读取设备/配置/接口/端点描述符并选择可用配置。VID/PID、配置编号、endpoint 地址等可能随设备和系统改变，应使用当前设备的描述符值。
2. **可选模式切换/重新枚举**：采用模式切换的设备可在控制请求后重新枚举；是否需要切换由设备接入分支决定。底层 USB token、握手与调度由 USB host controller 处理，上层服务按设备接口建立字节流。
3. **USBMUX 服务字节流**：在 USB 上通过 USBMUX 版本交换、逻辑连接等方式访问 Lockdown 服务端口。采用 USBMUX v2 的连接先完成相应版本交换；Lockdown 逻辑服务常用端口 62078，服务访问仍须遵循当前设备与 USBMUX 映射。
4. **Lockdown pairing/session**：如尚无有效配对，需走配对/信任流程；再启动 Lockdown session。若服务要求 SSL，则在该逻辑服务流执行 TLS。随后请求 CarKit 服务并使用返回的实际端口；某些会话可在服务通道再次启用 TLS。
5. **iAP2**：CarKit 字节流上启动 iAP2 Link，同步成功后在控制会话承载 CSM 识别、能力、认证及控制消息。
6. **CDC NCM 网络**：USB NCM NTB 承载 Ethernet datagram；网络层可能承载 IPv6/TCP/UDP。RTSP 风格控制和媒体/IP 数据走该网络，不是将 H.264 帧直接写入 iAP2 endpoint。
7. **AirPlay/RTSP 会话**：在网络地址上发现/邀请接收端，协商会话与动态媒体端口，再单独启动显示、音频和数据流。

```text
USB bulk
 ├─ USBMUX packet → Lockdown plist / TLS → CarKit 服务字节流 → iAP2 Link/CSM
 └─ NCM NTB → Ethernet → IPv6 → TCP/UDP → RTSP control / media data
```

各层可以并行准备，但上层访问必须满足相应服务与网络条件。USBMUX 中的 TCP 风格逻辑包与 NCM 网卡上的普通 TCP/IP 连接是不同封装。

#### 4.2 USB 角色与接入方向

车机连接手机与手机角色接入车机的 USB 方向不同。设备枚举、接口描述、端点和角色切换应按当前 host/device 角色处理，不能把接收端流程简单倒放。NCM 网络接口与 CarKit/iAP2 服务分别建立，不能用 USB bulk 块边界代替上层消息边界。

