# CarPlay iAP2 控制码字典（所选源码 catalog）（分册 04）

[返回目录](CarPlay-iAP2控制码字典.md) · [上一册](CarPlay-iAP2控制码字典-分册03.md) · [下一册](CarPlay-iAP2控制码字典-分册05.md)

### 0x5001 — NowPlayingUpdate

- 功能组：Now Playing；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[CarPlayGlance.kt:L11](DiPlay/shared/src/main/java/com/shilapi/xcertplay/glance/CarPlayGlance.kt#L11-L11)；[BydClusterSong.kt:L21](DiPlay/shared/src/main/java/com/shilapi/xcertplay/hud/BydClusterSong.kt#L21-L21)；[BydClusterSong.kt:L66](DiPlay/shared/src/main/java/com/shilapi/xcertplay/hud/BydClusterSong.kt#L66-L66)。
- 手机/发送侧词法证据（不等于已验证 handler）：[VirtualIap2Link.kt:L530](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L530-L530)；[VirtualIap2Link.kt:L656](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L656-L656)；[VirtualIap2Link.kt:L658](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/VirtualIap2Link.kt#L658-L658)。

### 0x5002 — StopNowPlayingUpdates

- 功能组：Now Playing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L416](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L416-L416)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L449](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L449-L449)；[Iap2Endpoint.kt:L450](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L450-L450)；[Iap2Endpoint.kt:L603](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L603-L603)。

### 0x5003 — SetNowPlayingInfo

- 功能组：Now Playing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L628](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L628-L628)。

### 0x5200 — StartRouteGuidanceUpdates

- 功能组：Navigation；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L417](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L417-L417)；[Iap2Messages.kt:L290](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/message/Iap2Messages.kt#L290-L290)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L62](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L62-L62)；[Iap2MessageIds.kt:L92](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L92-L92)；[Iap2Endpoint.kt:L431](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L431-L431)。

### 0x5201 — RouteGuidanceUpdate

- 功能组：Navigation；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[CarPlayGlance.kt:L11](DiPlay/shared/src/main/java/com/shilapi/xcertplay/glance/CarPlayGlance.kt#L11-L11)；[BydHudRouteState.kt:L246](DiPlay/shared/src/main/java/com/shilapi/xcertplay/hud/BydHudRouteState.kt#L246-L246)；[FceClusterOutput.kt:L125](DiPlay/shared/src/main/java/com/shilapi/xcertplay/hud/FceClusterOutput.kt#L125-L125)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L639](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L639-L639)；[Iap2IdentificationClient.kt:L286](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2IdentificationClient.kt#L286-L286)；[Iap2IdentificationClient.kt:L325](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2IdentificationClient.kt#L325-L325)。

### 0x5202 — RouteGuidanceManeuverUpdate

- 功能组：Navigation；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[CarPlayGlance.kt:L11](DiPlay/shared/src/main/java/com/shilapi/xcertplay/glance/CarPlayGlance.kt#L11-L11)；[BydHudRouteState.kt:L174](DiPlay/shared/src/main/java/com/shilapi/xcertplay/hud/BydHudRouteState.kt#L174-L174)；[BydHudRouteState.kt:L247](DiPlay/shared/src/main/java/com/shilapi/xcertplay/hud/BydHudRouteState.kt#L247-L247)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L640](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L640-L640)；[Iap2IdentificationClient.kt:L286](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2IdentificationClient.kt#L286-L286)；[Iap2IdentificationClient.kt:L326](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/transport/Iap2IdentificationClient.kt#L326-L326)。

### 0x5203 — StopRouteGuidanceUpdates

- 功能组：Navigation；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L418](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L418-L418)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L437](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L437-L437)；[Iap2Endpoint.kt:L438](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L438-L438)；[Iap2Endpoint.kt:L601](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L601-L601)。

### 0x5204 — LaneGuidanceInfoUpdate

- 功能组：Navigation；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[CarPlayGlance.kt:L29](DiPlay/shared/src/main/java/com/shilapi/xcertplay/glance/CarPlayGlance.kt#L29-L29)；[CarPlayGlance.kt:L40](DiPlay/shared/src/main/java/com/shilapi/xcertplay/glance/CarPlayGlance.kt#L40-L40)；[CarPlayGlance.kt:L60](DiPlay/shared/src/main/java/com/shilapi/xcertplay/glance/CarPlayGlance.kt#L60-L60)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L641](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L641-L641)。

### 0x5400 — assistiveTouch_startAssistiveTouchHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L710](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L710-L710)。

### 0x5401 — assistiveTouch_stopAssistiveTouchHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L716](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L716-L716)。

### 0x5402 — assistiveTouch_startAssistiveTouchUpdateHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L722](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L722-L722)。

### 0x5403 — NotifyStatusUpdate

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L727](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L727-L727)。

### 0x5404 — assistiveTouch_stopAssistiveTouchUpdateHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L729](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L729-L729)。

### 0x5601 — voiceOver_moveCursorHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L735](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L735-L735)。

### 0x5602 — voiceOver_selectCursorHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L741](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L741-L741)。

### 0x5603 — voiceOver_scrollPageHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L747](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L747-L747)。

### 0x5606 — voiceOver_speakTextHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L753](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L753-L753)。

### 0x5608 — voiceOver_pauseSpeakingHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L759](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L759-L759)。

### 0x5609 — voiceOver_resumeSpeakingHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L765](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L765-L765)。

### 0x560B — voiceOver_startInformationHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L771](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L771-L771)。

### 0x560C — VoiceOverInformation

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L777](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L777-L777)。

### 0x560D — voiceOver_stopInformationHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L783](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L783-L783)。

### 0x560E — voiceOver_updateInformationHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L789](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L789-L789)。

### 0x560F — voiceOver_startCursorInformationHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L795](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L795-L795)。

### 0x5610 — VoiceOverCursorInformation

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L801](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L801-L801)。

### 0x5611 — voiceOver_stopCursorInformationHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L807](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L807-L807)。

### 0x5612 — VoiceOver_startVoiceOverHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L813](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L813-L813)。

### 0x5613 — VoiceOver_stopVoiceOverHandler

- 功能组：VoiceOver and AssistiveTouch；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L819](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L819-L819)。

### 0x5700 — RequestWiFiInformation

- 功能组：WiFiSharing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L347](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L347-L347)；[Iap2Endpoint.kt:L348](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L348-L348)；[Iap2Endpoint.kt:L586](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L586-L586)。

### 0x5701 — WiFiInformation

- 功能组：WiFiSharing；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：
  - `0x0000 status: U8 required`
  - `0x0001 securityType: U8 optional`
  - `0x0002 SSID: STRING optional`
  - `0x0003 passphrase: STRING optional`
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2Messages.kt:L170](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/message/Iap2Messages.kt#L170-L170)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2Endpoint.kt:L353](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L353-L353)；[Iap2Endpoint.kt:L354](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L354-L354)；[Iap2Endpoint.kt:L587](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L587-L587)。

### 0x5702 — RequestAccessoryWiFiConfigurationInformation

- 功能组：WiFiSharing；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[Iap2IdentificationClient.kt:L453](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2IdentificationClient.kt#L453-L453)；[Iap2WirelessControlClient.kt:L127](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WirelessControlClient.kt#L127-L127)；[Iap2WirelessControlClient.kt:L128](DiPlay/shared/src/main/java/com/shilapi/xcertplay/transport/Iap2WirelessControlClient.kt#L128-L128)。
- 手机/发送侧词法证据（不等于已验证 handler）：[Iap2MessageIds.kt:L15](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L15-L15)；[Iap2MessageIds.kt:L43](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L43-L43)；[Iap2MessageIds.kt:L82](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/iap2/Iap2MessageIds.kt#L82-L82)。

