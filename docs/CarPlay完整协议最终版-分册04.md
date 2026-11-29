# Apple CarPlay 协议说明（分册 04）

[返回目录](CarPlay完整协议最终版.md) · [上一册](CarPlay完整协议最终版-分册03.md)

<a id="sec-14"></a>

### 14. 协议分支与兼容处理

#### 14.1 版本与能力判读

- RTSP/1.0 是控制报文语法，不是 CarPlay 全局版本。
- sourceVersion、model、protocolVersion 或 Bonjour protovers 按各自字段解释，不能用单一值决定全部 endpoint、codec 或密码套件。
- features、显示描述、audioFormats、HID 与 supported-message 列表确定候选能力；当前会话与逐流响应决定实际启用状态。

#### 14.2 无线拓扑与标识

P2P group、热点和既有 WLAN 是网络接入方式，不是协议版本。Bluetooth 地址、BSSID、设备标识、配对身份、display UUID 与 connection ID 各有独立作用域；不能仅因文本近似而互换。

#### 14.3 安全与媒体 profile

控制 AEAD、TLS、屏幕 AES-CTR 或 ChaCha20-Poly1305、音频 RTP 密文属于不同封装。媒体安全分支必须与当前认证状态和协商参数匹配，不得在验证失败后无条件降级，并仍声称已完成身份认证。

#### 14.4 可选功能与未知消息

副屏、数据流、主题模式、语音输入、路线/车辆状态和文件传输按能力启用。未知 endpoint、命令、opcode 或 codec 应保留其所属错误空间，按当前扩展策略处理；不得自动解释为成功、点击、播放或认证通过。

<a id="sec-15"></a>

### 15. 消息健壮性与错误处理

#### 15.1 消息恢复与长度

分别按 Link、CSM、TLV8、RTSP、AEAD、package 和媒体帧的长度恢复消息。限制各层长度、处理分片、校验 checksum/tag 和参数边界；一次网络或 USB 读取不能作为完整消息的判断依据。

#### 15.2 错误命名空间

iAP2 Link reset、CSM 认证失败、Pair TLV Error、无线配置 status、RTSP 响应状态和媒体 AEAD 失败分别解释。一个字段的 0/1 或成功码不能跨层映射。

#### 15.3 受保护状态

proof、签名、证书或 AEAD 验证失败时，不进入对应的可信/已认证状态。每条连接与流独立维护密钥、方向和 counter；重配对、设备切换或会话失效时释放对应临时状态。

#### 15.4 数据与资源边界

逐流确认 UUID、connection ID、动态端口、codec、输入标志和资源归属。RECORD 仅推进/激活会话，不应无条件清空有效密钥或流；TEARDOWN 与异常断链按作用域释放资源。
