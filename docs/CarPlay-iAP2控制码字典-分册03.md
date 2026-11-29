# CarPlay iAP2 控制码字典（所选源码 catalog）（分册 03）

[返回目录](CarPlay-iAP2控制码字典.md) · [上一册](CarPlay-iAP2控制码字典-分册02.md) · [下一册](CarPlay-iAP2控制码字典-分册04.md)

### 0x4170 — startListUpdatesHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L530](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L530-L530)；[VirtualIap2Link.kt:L650](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L650-L650)；[VirtualIap2Link.kt:L937](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L937-L937)。

### 0x4171 — ListUpdate

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L530](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L530-L530)；[VirtualIap2Link.kt:L650](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L650-L650)；[VirtualIap2Link.kt:L938](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L938-L938)。

### 0x4172 — stopListUpdatesHandler

- 功能组：Communications；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L654](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L654-L654)。

### 0x4300 — CarPlayAvailability

- 功能组：CarPlayConnectionRequest；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 wired: GROUP optional`
  - `0x0000/0x0000 wiredAvailable: U8 optional`
  - `0x0000/0x0001 usbIdentifier: STRING optional`
  - `0x0001 wireless: GROUP optional`
  - `0x0001/0x0000 wirelessAvailable: U8 optional`
  - `0x0001/0x0001 bluetoothIdentifier: STRING optional`
  - `0x0002 themeAssets: GROUP optional`
  - `0x0002/0x0000 themeAssetsAvailable: U8 optional`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L185](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L185-L185)；[Iap2IdentificationClient.kt:L442](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L442-L442)；[Iap2IdentificationClient.kt:L447](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L447-L447)。
- 手机/发送侧词法证据（不等于已验证 handler）：[SessionController.kt:L792](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L792-L792)；[AirPlayClient.kt:L2748](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L2748-L2748)；[BtSession.kt:L50](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/bt/BtSession.kt#L50-L50)。

### 0x4301 — CarPlayStartSession

- 功能组：CarPlayConnectionRequest；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 wired: GROUP optional`
  - `0x0000/0x0000 wiredIP: STRING optional repeatable`
  - `0x0000/0x0001 reserved: U32 optional`
  - `0x0001 wireless: GROUP optional`
  - `0x0001/0x0000 SSID: STRING optional`
  - `0x0001/0x0001 passphrase: STRING optional`
  - `0x0001/0x0002 channel: U8 optional`
  - `0x0001/0x0003 wirelessIP: STRING optional repeatable`
  - `0x0001/0x0004 securityType: U8 optional`
  - `0x0002 airPlayPort: U32 optional`
  - `0x0003 deviceIdentifier: STRING optional`
  - `0x0004 publicKey: STRING optional`
  - `0x0005 sourceVersion: STRING optional`
  - `0x0006 SDKVersion: STRING optional`
  - `0x0007 clusterAsset: GROUP optional`
  - `0x0007/0x0000 assetID: STRING optional`
  - `0x0007/0x0001 assetVersion: U32 optional`
  - `0x0008 mutualAuth: U8 optional`
- 配件/接收侧词法证据（不等于已验证 handler）：[WirelessStartupDiagnostics.kt:L41](DiPlay/shared/src/main/java/com/shilapi/xcertplay/network/WirelessStartupDiagnostics.kt#L41-L41)；[CarPlayController.kt:L3260](DiPlay/shared/src/main/java/com/shilapi/xcertplay/orchestration/CarPlayController.kt#L3260-L3260)；[Iap2IdentificationClient.kt:L185](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L185-L185)。
- 手机/发送侧词法证据（不等于已验证 handler）：[SessionController.kt:L87](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L87-L87)；[SessionController.kt:L88](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L88-L88)；[SessionController.kt:L165](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L165-L165)。

### 0x4302 — AvailableDigitalCarKeys

- 功能组：DigitalCarKey_Matching；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L334](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L334-L334)；[Iap2Endpoint.kt:L335](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L335-L335)；[Iap2Endpoint.kt:L584](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L584-L584)。

### 0x4303 — MatchedDigitalCarKeys

- 功能组：DigitalCarKey_Matching；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L340](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L340-L340)；[Iap2Endpoint.kt:L341](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L341-L341)；[Iap2Endpoint.kt:L585](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L585-L585)。

### 0x4C00 — StartMediaLibraryInformation

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L629](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L629-L629)。

### 0x4C01 — MediaLibraryInformation

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L630](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L630-L630)。

### 0x4C02 — StopMediaLibraryInformation

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L631](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L631-L631)。

### 0x4C03 — StartMediaLibraryUpdates

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L632](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L632-L632)。

### 0x4C04 — MediaLibraryUpdate

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L633](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L633-L633)。

### 0x4C05 — StopMediaLibraryUpdates

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L634](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L634-L634)。

### 0x4C06 — PlayMediaLibraryCurrentSelection

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L635](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L635-L635)。

### 0x4C07 — PlayMediaLibraryItems

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L636](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L636-L636)。

### 0x4C08 — PlayMediaLibraryCollection

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L637](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L637-L637)。

### 0x4C09 — PlayMediaLibrarySpecial

- 功能组：Media Library；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L638](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L638-L638)。

### 0x4E01 — BluetoothComponentInfo

- 功能组：Bluetooth connection status；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L656](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L656-L656)。

### 0x4E03 — StartBluetoothConnectionUpdates

- 功能组：Bluetooth connection status；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L662](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L662-L662)。

### 0x4E04 — BluetoothConnectionUpdate

- 功能组：Bluetooth connection status；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L668](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L668-L668)。

### 0x4E05 — StopBluetoothConnectionUpdates

- 功能组：Bluetooth connection status；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L674](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L674-L674)。

### 0x4E09 — DeviceInformationUpdate

- 功能组：DeviceNotifications；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 deviceName: STRING optional`
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L790](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L790-L790)；[VirtualIap2Link.kt:L932](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L932-L932)；[Iap2MessageIds.kt:L37](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L37-L37)。

### 0x4E0A — DeviceLanguageUpdate

- 功能组：DeviceNotifications；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 language: STRING optional`
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L931](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L931-L931)；[Iap2MessageIds.kt:L38](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L38-L38)；[Iap2SenderSession.kt:L350](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L350-L350)。

### 0x4E0B — DeviceTimeUpdate

- 功能组：DeviceNotifications；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 secondsSinceReferenceDate: U64 optional`
  - `0x0001 timeZoneOffsetMinutes: I16 optional`
  - `0x0002 daylightSavingsOffsetMinutes: I8 optional`
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L802](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L802-L802)；[VirtualIap2Link.kt:L930](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L930-L930)；[Iap2MessageIds.kt:L39](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L39-L39)。

### 0x4E0C — DeviceUuidUpdate

- 功能组：DeviceNotifications；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 deviceUUID: STRING optional`
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L929](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L929-L929)；[Iap2MessageIds.kt:L40](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L40-L40)；[Iap2SenderSession.kt:L687](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L687-L687)。

### 0x4E0D — WirelessCarPlayUpdate

- 功能组：DeviceNotifications；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 availability: U8 required`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L453](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L453-L453)；[Iap2WirelessControlClient.kt:L14](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WirelessControlClient.kt#L14-L14)；[Iap2WirelessControlClient.kt:L174](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WirelessControlClient.kt#L174-L174)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L20](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L20-L20)；[Iap2MessageIds.kt:L33](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L33-L33)；[Iap2MessageIds.kt:L80](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L80-L80)。

### 0x4E0E — DeviceTransportIdentifierNotification

- 功能组：DeviceNotifications；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 bluetoothMAC: STRING optional`
  - `0x0001 usbTransportIdentifier: STRING optional`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L453](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L453-L453)；[Iap2WirelessControlClient.kt:L14](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WirelessControlClient.kt#L14-L14)；[Iap2WirelessControlClient.kt:L185](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WirelessControlClient.kt#L185-L185)。
- 手机/发送侧词法证据（不等于已验证 handler）：[AirPlayClient.kt:L2748](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/AirPlayClient.kt#L2748-L2748)；[BtSession.kt:L50](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/bt/BtSession.kt#L50-L50)；[BtSession.kt:L71](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/bt/BtSession.kt#L71-L71)。

### 0x5000 — StartNowPlayingUpdates

- 功能组：Now Playing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L415](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L415-L415)；[Iap2Messages.kt:L279](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/message/Iap2Messages.kt#L279-L279)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L101](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L101-L101)；[VirtualIap2Link.kt:L530](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L530-L530)；[VirtualIap2Link.kt:L653](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L653-L653)。

