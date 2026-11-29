# CarPlay iAP2 控制码字典（所选源码 catalog）（分册 02）

[返回目录](CarPlay-iAP2控制码字典.md) · [上一册](CarPlay-iAP2控制码字典-分册01.md) · [下一册](CarPlay-iAP2控制码字典-分册03.md)

### 0x0D00 — StartRoadObjectDetection

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据：本次词法扫描未定位，不据此断言功能不存在。

### 0x0D01 — RoadObjectDetectionUpdate

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据：本次词法扫描未定位，不据此断言功能不存在。

### 0x0D02 — StopRoadObjectDetection

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据：本次词法扫描未定位，不据此断言功能不存在。

### 0x10DA — destinationSharing_StartDestinationInformation

- 功能组：Destination sharing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L834](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L834-L834)。

### 0x10DB — DestinationInformationUpdate

- 功能组：Destination sharing；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L840](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L840-L840)。

### 0x10DC — destinationSharing_StopDestinationInformation

- 功能组：Destination sharing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L846](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L846-L846)。

### 0x10DD — destinationSharing_DestinationInformationStatus

- 功能组：Destination sharing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L852](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L852-L852)。

### 0x1D00 — StartIdentification

- 功能组：Identification；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L218](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L218-L218)；[Iap2IdentificationClient.kt:L232](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L232-L232)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L23](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L23-L23)；[VirtualIap2Link.kt:L60](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L60-L60)；[VirtualIap2Link.kt:L480](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L480-L480)。

### 0x1D01 — IdentificationInformation

- 功能组：Identification；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 name: STRING required`
  - `0x0001 modelIdentifier: STRING required`
  - `0x0002 manufacturer: STRING required`
  - `0x0003 serialNumber: STRING required`
  - `0x0004 firmwareVersion: STRING required`
  - `0x0005 hardwareVersion: STRING required`
  - `0x0006 MessagesSentByAccessory: U16_LIST required`
  - `0x0007 MessagesReceivedFromDevice: U16_LIST required`
  - `0x0008 powerProvidingCapability: U8 optional`
  - `0x0009 maximumCurrentDrawnFromDevice: U16 optional`
  - `0x000A externalAccessoryProtocols: GROUP optional`
  - `0x000C currentLanguage: STRING required`
  - `0x000D supportedLanguages: STRING_LIST required`
  - `0x0010 USBHostTransport: GROUP optional`
  - `0x0010/0x0000 componentID: U16 optional`
  - `0x0010/0x0001 name: STRING optional`
  - `0x0010/0x0002 isSupported: VOID optional`
  - `0x0010/0x0003 interfaceNumber: U8 optional`
  - `0x0010/0x0004 isAvailable: VOID optional`
  - `0x0011 BluetoothTransport: GROUP optional`
  - `0x0011/0x0000 componentID: U16 optional`
  - `0x0011/0x0001 name: STRING optional`
  - `0x0011/0x0002 isSupported: VOID optional`
  - `0x0011/0x0003 bluetoothMAC: BYTES optional`
  - `0x0011/0x0004 transportName: STRING optional`
  - `0x0011/0x0005 isAvailable: VOID optional`
  - `0x0014 VehicleInformation: GROUP optional`
  - `0x0015 VehicleStatus: GROUP optional`
  - `0x0016 LocationInformation: GROUP optional`
  - `0x0018 WirelessCarPlayTransport: GROUP optional`
  - `0x0018/0x0000 componentID: U16 optional`
  - `0x0018/0x0001 SSID: STRING optional`
  - `0x0018/0x0002 isSupported: VOID optional`
  - `0x0018/0x0003 transportIdentifier: U16 optional`
  - `0x0018/0x0004 isAvailable: VOID optional`
  - `0x0018/0x0005 isEnabled: VOID optional`
  - `0x001E RouteGuidanceDisplayComponent: GROUP optional`
  - `0x001E/0x0000 Identifier: U16 required`
  - `0x001E/0x0001 Name: STRING required`
  - `0x001E/0x0002 MaxCurrentRoadNameLength: U16 optional`
  - `0x001E/0x0004 MaxAfterManeuverRoadNameLength: U16 optional`
  - `0x001E/0x0006 MaxGuidanceManeuverStorageCapacity: U16 optional`
  - `0x001E/0x0007 MaxLaneGuidanceDescriptionLength: U16 optional`
  - `0x001E/0x0008 MaxLaneGuidanceStorageCapacity: U16 optional`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L233](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L233-L233)；[Iap2IdentificationClient.kt:L321](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L321-L321)。
- 手机/发送侧词法证据（不等于已验证 handler）：[SessionController.kt:L383](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L383-L383)；[SessionController.kt:L390](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L390-L390)；[SessionController.kt:L2318](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L2318-L2318)。

### 0x1D02 — IdentificationAccepted

- 功能组：Identification；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L219](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L219-L219)；[Iap2IdentificationClient.kt:L234](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L234-L234)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L24](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L24-L24)；[VirtualIap2Link.kt:L528](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L528-L528)；[VirtualIap2Link.kt:L577](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L577-L577)。

### 0x1D03 — IdentificationRejected

- 功能组：Identification；catalog confidence：HIGH。
- 双端角色：双方依具体业务方向及状态处理；不能用这条元数据推断所有发起条件。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L220](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L220-L220)；[Iap2IdentificationClient.kt:L235](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L235-L235)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L28](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L28-L28)；[Iap2MessageIds.kt:L77](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L77-L77)；[Iap2Endpoint.kt:L156](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L156-L156)。

### 0x1D05 — CancelIdentification

- 功能组：Identification；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L162](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L162-L162)；[Iap2Endpoint.kt:L163](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L163-L163)；[Iap2Endpoint.kt:L567](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L567-L567)。

### 0x1D06 — IdentificationInformationUpdate

- 功能组：Identification；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L168](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L168-L168)；[Iap2Endpoint.kt:L169](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L169-L169)；[Iap2Endpoint.kt:L568](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L568-L568)。

### 0x4154 — startCallStateUpdatesHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L423](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L423-L423)；[Iap2Messages.kt:L305](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/message/Iap2Messages.kt#L305-L305)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L530](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L530-L530)；[VirtualIap2Link.kt:L632](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L632-L632)；[VirtualIap2Link.kt:L638](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L638-L638)。

### 0x4155 — CallStateUpdate

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[BydCarPlayCall.kt:L22](DiPlay/shared/src/main/java/com/shilapi/xcertplay/hud/BydCarPlayCall.kt#L22-L22)；[BydCarPlayCall.kt:L77](DiPlay/shared/src/main/java/com/shilapi/xcertplay/hud/BydCarPlayCall.kt#L77-L77)；[Iap2IdentificationClient.kt:L441](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L441-L441)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L530](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L530-L530)；[VirtualIap2Link.kt:L638](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L638-L638)；[VirtualIap2Link.kt:L935](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L935-L935)。

### 0x4156 — stopCallStateUpdatesHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L424](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L424-L424)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L473](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L473-L473)；[Iap2Endpoint.kt:L474](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L474-L474)；[Iap2Endpoint.kt:L607](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L607-L607)。

### 0x4157 — startCommunicationsUpdatesHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L421](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L421-L421)；[Iap2Messages.kt:L300](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/message/Iap2Messages.kt#L300-L300)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L530](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L530-L530)；[VirtualIap2Link.kt:L626](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L626-L626)；[VirtualIap2Link.kt:L629](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L629-L629)。

### 0x4158 — CommunicationsUpdate

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L440](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L440-L440)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L517](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L517-L517)；[VirtualIap2Link.kt:L530](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L530-L530)；[VirtualIap2Link.kt:L629](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L629-L629)。

### 0x4159 — stopCommunicationsUpdatesHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L422](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L422-L422)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L467](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L467-L467)；[Iap2Endpoint.kt:L468](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L468-L468)；[Iap2Endpoint.kt:L606](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L606-L606)。

### 0x415A — initiateCallHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L644](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L644-L644)。

### 0x415B — acceptCallHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L645](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L645-L645)。

### 0x415C — endCallHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L646](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L646-L646)。

### 0x415D — swapCallHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L647](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L647-L647)。

### 0x415E — mergeCallHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L648](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L648-L648)。

### 0x415F — holdStatusUpdateHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L649](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L649-L649)。

### 0x4160 — muteStatusUpdateHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L650](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L650-L650)。

### 0x4161 — sendDTMFHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L651](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L651-L651)。

