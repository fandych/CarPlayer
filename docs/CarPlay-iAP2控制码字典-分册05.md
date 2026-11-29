# CarPlay iAP2 控制码字典（所选源码 catalog）（分册 05）

[返回目录](CarPlay-iAP2控制码字典.md) · [上一册](CarPlay-iAP2控制码字典-分册04.md) · [下一册](CarPlay-iAP2控制码字典-分册06.md)

### 0x5703 — AccessoryWiFiConfigurationInformation

- 功能组：WiFiSharing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 BSSID: BYTES optional`
  - `0x0001 SSID: STRING optional`
  - `0x0002 passphrase: STRING optional`
  - `0x0003 securityType: U8 optional`
  - `0x0004 channel: U8 optional`
- 配件/接收侧词法证据（不等于已验证 handler）：[WirelessHotspotManager.kt:L28](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/WirelessHotspotManager.kt#L28-L28)；[WirelessHotspotManager.kt:L102](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/WirelessHotspotManager.kt#L102-L102)；[WirelessStartupDiagnostics.kt:L39](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/WirelessStartupDiagnostics.kt#L39-L39)。
- 手机/发送侧词法证据（不等于已验证 handler）：[MainActivity.kt:L842](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/MainActivity.kt#L842-L842)；[SessionController.kt:L377](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L377-L377)；[SessionController.kt:L398](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L398-L398)。

### 0x6800 — hid_StartHIDMsgHandler

- 功能组：HID and USB host；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L101](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L101-L101)；[VirtualIap2Link.kt:L423](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L423-L423)；[VirtualIap2Link.kt:L555](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L555-L555)。

### 0x6801 — hid_OutReport

- 功能组：HID and USB host；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L48](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L48-L48)；[Iap2SenderSession.kt:L14](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L14-L14)；[Iap2SenderSession.kt:L269](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L269-L269)。

### 0x6802 — hid_AccessoryHIDReportHandler

- 功能组：HID and USB host；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[SessionController.kt:L2341](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L2341-L2341)；[SessionController.kt:L2345](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L2345-L2345)；[SessionController.kt:L2347](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L2347-L2347)。

### 0x6803 — hid_StopHIDMsgHandler

- 功能组：HID and USB host；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L50](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L50-L50)；[Iap2Endpoint.kt:L688](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L688-L688)。

### 0x6804 — hid_GetReport

- 功能组：HID and USB host；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L689](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L689-L689)。

### 0x6805 — hid_AccessoryHIDGetReportResponseHandler

- 功能组：HID and USB host；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L691](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L691-L691)。

### 0x6807 — hid_ComponentUpdate

- 功能组：HID and USB host；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L696](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L696-L696)。

### 0x7E00 — usbHostMode_StartUSBHostModeHandler

- 功能组：HID and USB host；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L698](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L698-L698)。

### 0x7E02 — usbHostMode_StopUSBHostModeHandler

- 功能组：HID and USB host；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L704](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L704-L704)。

### 0xA100 — StartVehicleStatusUpdates

- 功能组：Vehicle；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2VehicleStatus.kt:L43](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2VehicleStatus.kt#L43-L43)；[Iap2VehicleStatus.kt:L47](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2VehicleStatus.kt#L47-L47)；[Iap2VehicleStatus.kt:L100](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2VehicleStatus.kt#L100-L100)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L933](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L933-L933)；[Iap2Endpoint.kt:L624](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L624-L624)；[Iap2VehicleStatus.kt:L43](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2VehicleStatus.kt#L43-L43)。

### 0xA101 — VehicleStatusUpdate

- 功能组：Vehicle；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2VehicleStatus.kt:L43](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2VehicleStatus.kt#L43-L43)；[Iap2VehicleStatus.kt:L48](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2VehicleStatus.kt#L48-L48)；[Iap2VehicleStatus.kt:L128](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2VehicleStatus.kt#L128-L128)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L531](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L531-L531)；[Iap2Endpoint.kt:L625](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L625-L625)；[Iap2VehicleStatus.kt:L43](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2VehicleStatus.kt#L43-L43)。

### 0xA102 — StopVehicleStatusUpdates

- 功能组：Vehicle；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2VehicleStatus.kt:L49](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2VehicleStatus.kt#L49-L49)；[Iap2VehicleStatus.kt:L100](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2VehicleStatus.kt#L100-L100)；[Iap2VehicleStatus.kt:L110](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2VehicleStatus.kt#L110-L110)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L626](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L626-L626)；[Iap2VehicleStatus.kt:L49](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2VehicleStatus.kt#L49-L49)；[Iap2VehicleStatus.kt:L100](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2VehicleStatus.kt#L100-L100)。

### 0xAA00 — RequestAuthenticationCertificate

- 功能组：AccAuthentication；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2MfiAuthenticationClient.kt:L46](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L46-L46)；[Iap2MfiAuthenticationClient.kt:L104](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L104-L104)；[Iap2IdentificationClient.kt:L429](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L429-L429)。
- 手机/发送侧词法证据（不等于已验证 handler）：[SessionController.kt:L1840](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L1840-L1840)；[VirtualIap2Link.kt:L24](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L24-L24)；[VirtualIap2Link.kt:L235](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L235-L235)。

### 0xAA01 — AuthenticationCertificate

- 功能组：AccAuthentication；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 certificate: BYTES required`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2MfiAuthenticationClient.kt:L48](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L48-L48)；[Iap2MfiAuthenticationClient.kt:L105](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L105-L105)；[Iap2IdentificationClient.kt:L413](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L413-L413)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L529](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L529-L529)；[Iap2MessageIds.kt:L54](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L54-L54)；[Iap2SenderSession.kt:L13](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L13-L13)。

### 0xAA02 — RequestAuthenticationChallengeResponse

- 功能组：AccAuthentication；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 challenge: BYTES required`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2MfiAuthenticationClient.kt:L55](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L55-L55)；[Iap2MfiAuthenticationClient.kt:L106](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L106-L106)；[Iap2IdentificationClient.kt:L430](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L430-L430)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L24](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L24-L24)；[VirtualIap2Link.kt:L475](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L475-L475)；[VirtualIap2Link.kt:L529](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L529-L529)。

### 0xAA03 — AuthenticationResponse

- 功能组：AccAuthentication；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 signatureResponse: BYTES required`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2MfiAuthenticationClient.kt:L58](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L58-L58)；[Iap2MfiAuthenticationClient.kt:L107](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L107-L107)；[Iap2IdentificationClient.kt:L414](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L414-L414)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L24](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L24-L24)；[VirtualIap2Link.kt:L529](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L529-L529)；[VirtualIap2Link.kt:L613](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L613-L613)。

### 0xAA04 — AuthenticationFailed

- 功能组：AccAuthentication；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2MfiAuthenticationClient.kt:L64](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L64-L64)；[Iap2MfiAuthenticationClient.kt:L108](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L108-L108)；[Iap2IdentificationClient.kt:L431](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L431-L431)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L592](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L592-L592)；[Iap2MessageIds.kt:L57](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L57-L57)；[Iap2SenderSession.kt:L584](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L584-L584)。

### 0xAA05 — AuthenticationSucceeded

- 功能组：AccAuthentication；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2MfiAuthenticationClient.kt:L60](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L60-L60)；[Iap2MfiAuthenticationClient.kt:L61](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L61-L61)；[Iap2MfiAuthenticationClient.kt:L109](DiPlay/shared/src/main/java/com/shilapi/xcertplay/mfi/Iap2MfiAuthenticationClient.kt#L109-L109)。
- 手机/发送侧词法证据（不等于已验证 handler）：[SessionController.kt:L1840](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L1840-L1840)；[VirtualIap2Link.kt:L24](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L24-L24)；[VirtualIap2Link.kt:L235](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L235-L235)。

### 0xAA06 — AuthenticationCertificateSerial

- 功能组：AccAuthentication；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L24](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L24-L24)；[VirtualIap2Link.kt:L528](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L528-L528)；[VirtualIap2Link.kt:L586](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L586-L586)。

### 0xAA10 — RequestDeviceCertificate

- 功能组：DeviceAuthentication；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L221](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L221-L221)；[Iap2Endpoint.kt:L222](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L222-L222)；[Iap2Endpoint.kt:L576](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L576-L576)。

### 0xAA11 — AuthenticationCertificate

- 功能组：DeviceAuthentication；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L227](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L227-L227)；[Iap2Endpoint.kt:L228](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L228-L228)；[Iap2Endpoint.kt:L577](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L577-L577)。

### 0xAA12 — RequestDeviceChallengeResponse

- 功能组：DeviceAuthentication；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L233](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L233-L233)；[Iap2Endpoint.kt:L234](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L234-L234)；[Iap2Endpoint.kt:L578](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L578-L578)。

### 0xAA13 — AuthenticationResponse

- 功能组：DeviceAuthentication；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L239](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L239-L239)；[Iap2Endpoint.kt:L240](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L240-L240)；[Iap2Endpoint.kt:L579](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L579-L579)。

### 0xAA14 — DeviceAuthenticationFailed

- 功能组：DeviceAuthentication；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L245](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L245-L245)；[Iap2Endpoint.kt:L246](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L246-L246)；[Iap2Endpoint.kt:L580](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L580-L580)。

### 0xAA15 — DeviceAuthenticationSucceeded

- 功能组：DeviceAuthentication；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L251](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L251-L251)；[Iap2Endpoint.kt:L252](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L252-L252)；[Iap2Endpoint.kt:L581](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L581-L581)。

### 0xAD00 — appLinks_start

- 功能组：App links and launch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L720](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L720-L720)；[Iap2Endpoint.kt:L679](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L679-L679)。

### 0xAD01 — AppLinksUpdate

- 功能组：App links and launch；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L680](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L680-L680)。

### 0xAD02 — appLinks_stop

- 功能组：App links and launch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L720](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L720-L720)；[Iap2Endpoint.kt:L681](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L681-L681)。

### 0xAD03 — appLinks_requestAppIcons

- 功能组：App links and launch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L720](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L720-L720)；[Iap2Endpoint.kt:L682](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L682-L682)。

### 0xAD04 — AppIconResponse

- 功能组：App links and launch；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L683](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L683-L683)。

