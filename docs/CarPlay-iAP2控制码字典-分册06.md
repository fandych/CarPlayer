# CarPlay iAP2 控制码字典（所选源码 catalog）（分册 06）

[返回目录](CarPlay-iAP2控制码字典.md) · [上一册](CarPlay-iAP2控制码字典-分册05.md)

### 0xAE00 — StartPowerUpdates

- 功能组：Power；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L419](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L419-L419)；[Iap2Messages.kt:L295](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/message/Iap2Messages.kt#L295-L295)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L63](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L63-L63)；[Iap2MessageIds.kt:L93](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L93-L93)；[Iap2Endpoint.kt:L411](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L411-L411)。

### 0xAE01 — PowerUpdate

- 功能组：Power；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L439](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L439-L439)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L412](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L412-L412)；[Iap2Endpoint.kt:L595](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L595-L595)；[Iap2IdentificationClient.kt:L327](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2IdentificationClient.kt#L327-L327)。

### 0xAE02 — StopPowerUpdates

- 功能组：Power；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L420](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L420-L420)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L413](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L413-L413)；[Iap2Endpoint.kt:L596](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L596-L596)；[Iap2IdentificationClient.kt:L309](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2IdentificationClient.kt#L309-L309)。

### 0xAE03 — PowerSourceUpdate

- 功能组：Power；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 AvailableCurrentForDevice: U16 optional`
  - `0x0001 IsDeviceBatteryCharging: U8 optional`
  - `0x0003 AvailableSiphoningCurrent: U16 optional`
  - `0x0004 ReserveCurrent: U16 optional`
  - `0x0005 MaxNonSiphoningCurrentExceeded: VOID optional`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L333](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L333-L333)；[Iap2IdentificationClient.kt:L425](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L425-L425)；[Iap2IdentificationClient.kt:L446](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L446-L446)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L414](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L414-L414)；[Iap2Endpoint.kt:L415](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L415-L415)；[Iap2Endpoint.kt:L597](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L597-L597)。

### 0xAE05 — AccessoryPowerUpdate

- 功能组：Power；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L427](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L427-L427)；[Iap2Endpoint.kt:L598](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L598-L598)。

### 0xAE06 — AccessoryResetBaseCurrent

- 功能组：Power；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L428](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L428-L428)；[Iap2Endpoint.kt:L429](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L429-L429)；[Iap2Endpoint.kt:L599](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L599-L599)。

### 0xB102 — blePairing_accessoryStateUpdateHandler

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L881](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L881-L881)。

### 0xB103 — blePairing_accessoryPairingInfoHandler

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L887](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L887-L887)。

### 0xB105 — blePairing_accessoryPairingDataHandler

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L893](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L893-L893)。

### 0xB107 — blePairing_stopBLEUpdates

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L898](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L898-L898)。

### 0xDA00 — digitalAudio_start

- 功能组：DigitalAudio；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L553](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L553-L553)；[Iap2Endpoint.kt:L621](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L621-L621)。

### 0xDA01 — DigitalAudioInformationUpdate

- 功能组：DigitalAudio；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L554](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L554-L554)；[Iap2Endpoint.kt:L555](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L555-L555)；[Iap2Endpoint.kt:L622](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L622-L622)。

### 0xDA02 — digitalAudio_stop

- 功能组：DigitalAudio；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L556](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L556-L556)；[Iap2Endpoint.kt:L623](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L623-L623)。

### 0xEA00 — externalAccessory_openEASession

- 功能组：ExternalAccessory；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L433](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L433-L433)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L68](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L68-L68)；[Iap2SenderSession.kt:L214](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L214-L214)；[Iap2SenderSession.kt:L249](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L249-L249)。

### 0xEA01 — externalAccessory_closeEASession

- 功能组：ExternalAccessory；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L434](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L434-L434)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L69](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L69-L69)；[Iap2Endpoint.kt:L536](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L536-L536)；[Iap2Endpoint.kt:L537](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L537-L537)。

### 0xEA02 — requestAppLaunchHandler

- 功能组：External Accessory；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L531](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L531-L531)；[Iap2Endpoint.kt:L684](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L684-L684)。

### 0xEA03 — externalaccessory_statusEASessionHandler

- 功能组：ExternalAccessory；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L70](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L70-L70)；[Iap2SenderSession.kt:L115](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L115-L115)；[Iap2SenderSession.kt:L246](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2SenderSession.kt#L246-L246)。

### 0xFFF0 — GPRMCDataStatusValues

- 功能组：Location；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L517](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L517-L517)；[VirtualIap2Link.kt:L771](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L771-L771)；[VirtualIap2Link.kt:L950](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L950-L950)。

### 0xFFFA — StartLocationInformation

- 功能组：Location；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L310](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L310-L310)；[Iap2IdentificationClient.kt:L451](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L451-L451)；[Iap2LocationClient.kt:L36](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2LocationClient.kt#L36-L36)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L517](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L517-L517)；[VirtualIap2Link.kt:L771](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L771-L771)；[VirtualIap2Link.kt:L943](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L943-L943)。

### 0xFFFB — LocationInformation

- 功能组：Location；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 NMEA: STRING optional`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L305](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L305-L305)；[Iap2IdentificationClient.kt:L450](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L450-L450)；[Iap2LocationClient.kt:L51](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2LocationClient.kt#L51-L51)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L531](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L531-L531)；[VirtualIap2Link.kt:L532](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L532-L532)；[Iap2Endpoint.kt:L397](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L397-L397)。

### 0xFFFC — StopLocationInformation

- 功能组：Location；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L310](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L310-L310)；[Iap2IdentificationClient.kt:L452](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L452-L452)；[Iap2LocationClient.kt:L147](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2LocationClient.kt#L147-L147)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L404](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L404-L404)；[Iap2Endpoint.kt:L405](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L405-L405)；[Iap2Endpoint.kt:L593](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L593-L593)。

## 提取校验

- 已逐项解析 ALL 注册表，集合等于 61 个具名声明加 90 个内联声明。
- 总数 151，唯一 ID 151，无重复 ID；具名声明全部进入 ALL。
- 保留嵌套字段、必选/可选、重复字段和本地 confidence；不执行任何下载仓库脚本。
- 此校验不是消息互通、认证、编码或实车测试。
