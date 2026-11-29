# CarPlay iAP2 控制码字典（所选源码 catalog）（分册 01）

[返回目录](CarPlay-iAP2控制码字典.md) · [下一册](CarPlay-iAP2控制码字典-分册02.md)

# CarPlay iAP2 控制码字典（所选源码 catalog）

> 来自 DiPlay 的 151 个端点声明：61 个具名、90 个内联。它包括一般 iAP2 能力，不代表全部都是 CarPlay 必选功能或均有 handler。方向和 confidence 是本地 catalog metadata，不是 Apple 官方授权说明。

配套：[控制码、认证及媒体格式详解](CarPlay控制码认证与媒体格式详解.md)；[CSV](CarPlay-iAP2-endpoints.csv)。

## 阅读和双端处理规则

- IPHONE_TO_ACCESSORY：手机角色生成/发送，配件接收；ACCESSORY_TO_IPHONE：配件生成/发送，手机接收；BIDIRECTIONAL：依业务和会话状态处理。socket 的 client/server 身份不改变这一方向。
- 有字段 schema 时按所列类型、required、repeatable 及分组路径解析；没有 schema 只说明本地没有完整 typed 定义，不能认定 body 为空。
- 字段 0x0000 在每条消息/嵌套分组中独立命名；不是全协议通用成功码。
- 源码引用采用词法扫描，可能是常量、构造器、能力声明或日志；**不能自动认定该代码就是完整 handler**。真正执行过程见配套详解的核心流程与处理矩阵。
- 未定位的方向/行为不猜测；未知/未实现请求不得伪造成功或认证通过，应用需保留边界和必要的错误/超时路径。

## 全部端点索引

| ID | 名称 | 功能组 | 方向 | Schema 顶层字段数 | 声明位置 |
|---|---|---|---|---:|---|
| 0x0000 | pingHandler | Test | 配件 → 手机 | 0 | [L553](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L553-L553) |
| 0x0001 | userNotificationHandler | Test | 配件 → 手机 | 0 | [L554](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L554-L554) |
| 0x0004 | sendPingAccHandler | Test | 配件 → 手机 | 0 | [L555](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L555-L555) |
| 0x0005 | pingAccHandler | Test | 配件 → 手机 | 0 | [L556](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L556-L556) |
| 0x00B0 | oobBtPairing_startPairing | Other endpoints | 手机 → 配件 | 0 | [L861](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L861-L861) |
| 0x00B1 | oobBtPairing_accessoryInfoHandler | Other endpoints | 配件 → 手机 | 0 | [L862](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L862-L862) |
| 0x00B2 | oobBtPairing_pairingLinkKeyInfo | Other endpoints | 手机 → 配件 | 0 | [L868](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L868-L868) |
| 0x00B3 | oobBtPairing_completionInfoHandler | Other endpoints | 配件 → 手机 | 0 | [L874](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L874-L874) |
| 0x00B4 | oobBtPairing_stopPairing | Other endpoints | 手机 → 配件 | 0 | [L880](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L880-L880) |
| 0x0B00 | oobBtPairing2_startPairing | BLE and OOB pairing | 手机 → 配件 | 0 | [L828](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L828-L828) |
| 0x0B01 | oobBtPairing2_accessoryInfoHandler | BLE and OOB pairing | 配件 → 手机 | 0 | [L829](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L829-L829) |
| 0x0B02 | oobBtPairing2_statusHandler | BLE and OOB pairing | 配件 → 手机 | 0 | [L835](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L835-L835) |
| 0x0B03 | oobBtPairing2_stopPairing | BLE and OOB pairing | 手机 → 配件 | 0 | [L836](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L836-L836) |
| 0x0D00 | StartRoadObjectDetection | Other endpoints | 手机 → 配件 | 0 | [L881](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L881-L881) |
| 0x0D01 | RoadObjectDetectionUpdate | Other endpoints | 手机 → 配件 | 0 | [L882](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L882-L882) |
| 0x0D02 | StopRoadObjectDetection | Other endpoints | 手机 → 配件 | 0 | [L883](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L883-L883) |
| 0x10DA | destinationSharing_StartDestinationInformation | Destination sharing | 配件 → 手机 | 0 | [L837](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L837-L837) |
| 0x10DB | DestinationInformationUpdate | Destination sharing | 手机 → 配件 | 0 | [L843](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L843-L843) |
| 0x10DC | destinationSharing_StopDestinationInformation | Destination sharing | 配件 → 手机 | 0 | [L849](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L849-L849) |
| 0x10DD | destinationSharing_DestinationInformationStatus | Destination sharing | 配件 → 手机 | 0 | [L855](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L855-L855) |
| 0x1D00 | StartIdentification | Identification | 手机 → 配件 | 0 | [L70](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L70-L70) |
| 0x1D01 | IdentificationInformation | Identification | 配件 → 手机 | 20 | [L76](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L76-L76) |
| 0x1D02 | IdentificationAccepted | Identification | 手机 → 配件 | 0 | [L154](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L154-L154) |
| 0x1D03 | IdentificationRejected | Identification | 双向 | 0 | [L160](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L160-L160) |
| 0x1D05 | CancelIdentification | Identification | 配件 → 手机 | 0 | [L166](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L166-L166) |
| 0x1D06 | IdentificationInformationUpdate | Identification | 配件 → 手机 | 0 | [L172](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L172-L172) |
| 0x4154 | startCallStateUpdatesHandler | Communications | 配件 → 手机 | 0 | [L465](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L465-L465) |
| 0x4155 | CallStateUpdate | Communications | 手机 → 配件 | 0 | [L646](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L646-L646) |
| 0x4156 | stopCallStateUpdatesHandler | Communications | 配件 → 手机 | 0 | [L477](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L477-L477) |
| 0x4157 | startCommunicationsUpdatesHandler | Communications | 配件 → 手机 | 0 | [L459](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L459-L459) |
| 0x4158 | CommunicationsUpdate | Communications | 手机 → 配件 | 0 | [L647](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L647-L647) |
| 0x4159 | stopCommunicationsUpdatesHandler | Communications | 配件 → 手机 | 0 | [L471](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L471-L471) |
| 0x415A | initiateCallHandler | Communications | 配件 → 手机 | 0 | [L648](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L648-L648) |
| 0x415B | acceptCallHandler | Communications | 配件 → 手机 | 0 | [L649](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L649-L649) |
| 0x415C | endCallHandler | Communications | 配件 → 手机 | 0 | [L650](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L650-L650) |
| 0x415D | swapCallHandler | Communications | 配件 → 手机 | 0 | [L651](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L651-L651) |
| 0x415E | mergeCallHandler | Communications | 配件 → 手机 | 0 | [L652](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L652-L652) |
| 0x415F | holdStatusUpdateHandler | Communications | 配件 → 手机 | 0 | [L653](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L653-L653) |
| 0x4160 | muteStatusUpdateHandler | Communications | 配件 → 手机 | 0 | [L654](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L654-L654) |
| 0x4161 | sendDTMFHandler | Communications | 配件 → 手机 | 0 | [L655](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L655-L655) |
| 0x4170 | startListUpdatesHandler | Communications | 配件 → 手机 | 0 | [L656](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L656-L656) |
| 0x4171 | ListUpdate | Communications | 手机 → 配件 | 0 | [L657](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L657-L657) |
| 0x4172 | stopListUpdatesHandler | Communications | 配件 → 手机 | 0 | [L658](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L658-L658) |
| 0x4300 | CarPlayAvailability | CarPlayConnectionRequest | 手机 → 配件 | 3 | [L262](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L262-L262) |
| 0x4301 | CarPlayStartSession | CarPlayConnectionRequest | 配件 → 手机 | 9 | [L294](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L294-L294) |
| 0x4302 | AvailableDigitalCarKeys | DigitalCarKey_Matching | 配件 → 手机 | 0 | [L338](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L338-L338) |
| 0x4303 | MatchedDigitalCarKeys | DigitalCarKey_Matching | 手机 → 配件 | 0 | [L344](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L344-L344) |
| 0x4C00 | StartMediaLibraryInformation | Media Library | 配件 → 手机 | 0 | [L633](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L633-L633) |
| 0x4C01 | MediaLibraryInformation | Media Library | 手机 → 配件 | 0 | [L634](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L634-L634) |
| 0x4C02 | StopMediaLibraryInformation | Media Library | 配件 → 手机 | 0 | [L635](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L635-L635) |
| 0x4C03 | StartMediaLibraryUpdates | Media Library | 配件 → 手机 | 0 | [L636](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L636-L636) |
| 0x4C04 | MediaLibraryUpdate | Media Library | 手机 → 配件 | 0 | [L637](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L637-L637) |
| 0x4C05 | StopMediaLibraryUpdates | Media Library | 配件 → 手机 | 0 | [L638](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L638-L638) |
| 0x4C06 | PlayMediaLibraryCurrentSelection | Media Library | 配件 → 手机 | 0 | [L639](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L639-L639) |
| 0x4C07 | PlayMediaLibraryItems | Media Library | 配件 → 手机 | 0 | [L640](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L640-L640) |
| 0x4C08 | PlayMediaLibraryCollection | Media Library | 配件 → 手机 | 0 | [L641](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L641-L641) |
| 0x4C09 | PlayMediaLibrarySpecial | Media Library | 配件 → 手机 | 0 | [L642](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L642-L642) |
| 0x4E01 | BluetoothComponentInfo | Bluetooth connection status | 配件 → 手机 | 0 | [L659](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L659-L659) |
| 0x4E03 | StartBluetoothConnectionUpdates | Bluetooth connection status | 配件 → 手机 | 0 | [L665](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L665-L665) |
| 0x4E04 | BluetoothConnectionUpdate | Bluetooth connection status | 手机 → 配件 | 0 | [L671](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L671-L671) |
| 0x4E05 | StopBluetoothConnectionUpdates | Bluetooth connection status | 配件 → 手机 | 0 | [L677](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L677-L677) |
| 0x4E09 | DeviceInformationUpdate | DeviceNotifications | 手机 → 配件 | 1 | [L484](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L484-L484) |
| 0x4E0A | DeviceLanguageUpdate | DeviceNotifications | 手机 → 配件 | 1 | [L491](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L491-L491) |
| 0x4E0B | DeviceTimeUpdate | DeviceNotifications | 手机 → 配件 | 3 | [L498](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L498-L498) |
| 0x4E0C | DeviceUuidUpdate | DeviceNotifications | 手机 → 配件 | 1 | [L509](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L509-L509) |
| 0x4E0D | WirelessCarPlayUpdate | DeviceNotifications | 手机 → 配件 | 1 | [L516](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L516-L516) |
| 0x4E0E | DeviceTransportIdentifierNotification | DeviceNotifications | 手机 → 配件 | 2 | [L523](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L523-L523) |
| 0x5000 | StartNowPlayingUpdates | Now Playing | 配件 → 手机 | 0 | [L447](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L447-L447) |
| 0x5001 | NowPlayingUpdate | Now Playing | 手机 → 配件 | 0 | [L631](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L631-L631) |
| 0x5002 | StopNowPlayingUpdates | Now Playing | 配件 → 手机 | 0 | [L453](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L453-L453) |
| 0x5003 | SetNowPlayingInfo | Now Playing | 配件 → 手机 | 0 | [L632](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L632-L632) |
| 0x5200 | StartRouteGuidanceUpdates | Navigation | 配件 → 手机 | 0 | [L435](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L435-L435) |
| 0x5201 | RouteGuidanceUpdate | Navigation | 手机 → 配件 | 0 | [L643](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L643-L643) |
| 0x5202 | RouteGuidanceManeuverUpdate | Navigation | 手机 → 配件 | 0 | [L644](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L644-L644) |
| 0x5203 | StopRouteGuidanceUpdates | Navigation | 配件 → 手机 | 0 | [L441](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L441-L441) |
| 0x5204 | LaneGuidanceInfoUpdate | Navigation | 手机 → 配件 | 0 | [L645](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L645-L645) |
| 0x5400 | assistiveTouch_startAssistiveTouchHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L713](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L713-L713) |
| 0x5401 | assistiveTouch_stopAssistiveTouchHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L719](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L719-L719) |
| 0x5402 | assistiveTouch_startAssistiveTouchUpdateHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L725](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L725-L725) |
| 0x5403 | NotifyStatusUpdate | VoiceOver and AssistiveTouch | 手机 → 配件 | 0 | [L731](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L731-L731) |
| 0x5404 | assistiveTouch_stopAssistiveTouchUpdateHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L732](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L732-L732) |
| 0x5601 | voiceOver_moveCursorHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L738](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L738-L738) |
| 0x5602 | voiceOver_selectCursorHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L744](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L744-L744) |
| 0x5603 | voiceOver_scrollPageHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L750](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L750-L750) |
| 0x5606 | voiceOver_speakTextHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L756](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L756-L756) |
| 0x5608 | voiceOver_pauseSpeakingHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L762](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L762-L762) |
| 0x5609 | voiceOver_resumeSpeakingHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L768](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L768-L768) |
| 0x560B | voiceOver_startInformationHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L774](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L774-L774) |
| 0x560C | VoiceOverInformation | VoiceOver and AssistiveTouch | 手机 → 配件 | 0 | [L780](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L780-L780) |
| 0x560D | voiceOver_stopInformationHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L786](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L786-L786) |
| 0x560E | voiceOver_updateInformationHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L792](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L792-L792) |
| 0x560F | voiceOver_startCursorInformationHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L798](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L798-L798) |
| 0x5610 | VoiceOverCursorInformation | VoiceOver and AssistiveTouch | 手机 → 配件 | 0 | [L804](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L804-L804) |
| 0x5611 | voiceOver_stopCursorInformationHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L810](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L810-L810) |
| 0x5612 | VoiceOver_startVoiceOverHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L816](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L816-L816) |
| 0x5613 | VoiceOver_stopVoiceOverHandler | VoiceOver and AssistiveTouch | 配件 → 手机 | 0 | [L822](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L822-L822) |
| 0x5700 | RequestWiFiInformation | WiFiSharing | 配件 → 手机 | 0 | [L351](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L351-L351) |
| 0x5701 | WiFiInformation | WiFiSharing | 手机 → 配件 | 4 | [L357](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L357-L357) |
| 0x5702 | RequestAccessoryWiFiConfigurationInformation | WiFiSharing | 手机 → 配件 | 0 | [L369](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L369-L369) |
| 0x5703 | AccessoryWiFiConfigurationInformation | WiFiSharing | 配件 → 手机 | 5 | [L375](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L375-L375) |
| 0x6800 | hid_StartHIDMsgHandler | HID and USB host | 配件 → 手机 | 0 | [L689](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L689-L689) |
| 0x6801 | hid_OutReport | HID and USB host | 手机 → 配件 | 0 | [L690](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L690-L690) |
| 0x6802 | hid_AccessoryHIDReportHandler | HID and USB host | 配件 → 手机 | 0 | [L691](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L691-L691) |
| 0x6803 | hid_StopHIDMsgHandler | HID and USB host | 配件 → 手机 | 0 | [L692](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L692-L692) |
| 0x6804 | hid_GetReport | HID and USB host | 手机 → 配件 | 0 | [L693](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L693-L693) |
| 0x6805 | hid_AccessoryHIDGetReportResponseHandler | HID and USB host | 配件 → 手机 | 0 | [L694](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L694-L694) |
| 0x6807 | hid_ComponentUpdate | HID and USB host | 手机 → 配件 | 0 | [L700](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L700-L700) |
| 0x7E00 | usbHostMode_StartUSBHostModeHandler | HID and USB host | 配件 → 手机 | 0 | [L701](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L701-L701) |
| 0x7E02 | usbHostMode_StopUSBHostModeHandler | HID and USB host | 配件 → 手机 | 0 | [L707](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L707-L707) |
| 0xA100 | StartVehicleStatusUpdates | Vehicle | 手机 → 配件 | 0 | [L628](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L628-L628) |
| 0xA101 | VehicleStatusUpdate | Vehicle | 配件 → 手机 | 0 | [L629](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L629-L629) |
| 0xA102 | StopVehicleStatusUpdates | Vehicle | 手机 → 配件 | 0 | [L630](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L630-L630) |
| 0xAA00 | RequestAuthenticationCertificate | AccAuthentication | 手机 → 配件 | 0 | [L179](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L179-L179) |
| 0xAA01 | AuthenticationCertificate | AccAuthentication | 配件 → 手机 | 1 | [L185](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L185-L185) |
| 0xAA02 | RequestAuthenticationChallengeResponse | AccAuthentication | 手机 → 配件 | 1 | [L192](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L192-L192) |
| 0xAA03 | AuthenticationResponse | AccAuthentication | 配件 → 手机 | 1 | [L199](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L199-L199) |
| 0xAA04 | AuthenticationFailed | AccAuthentication | 手机 → 配件 | 0 | [L206](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L206-L206) |
| 0xAA05 | AuthenticationSucceeded | AccAuthentication | 手机 → 配件 | 0 | [L212](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L212-L212) |
| 0xAA06 | AuthenticationCertificateSerial | AccAuthentication | 配件 → 手机 | 0 | [L218](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L218-L218) |
| 0xAA10 | RequestDeviceCertificate | DeviceAuthentication | 配件 → 手机 | 0 | [L225](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L225-L225) |
| 0xAA11 | AuthenticationCertificate | DeviceAuthentication | 手机 → 配件 | 0 | [L231](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L231-L231) |
| 0xAA12 | RequestDeviceChallengeResponse | DeviceAuthentication | 配件 → 手机 | 0 | [L237](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L237-L237) |
| 0xAA13 | AuthenticationResponse | DeviceAuthentication | 手机 → 配件 | 0 | [L243](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L243-L243) |
| 0xAA14 | DeviceAuthenticationFailed | DeviceAuthentication | 配件 → 手机 | 0 | [L249](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L249-L249) |
| 0xAA15 | DeviceAuthenticationSucceeded | DeviceAuthentication | 配件 → 手机 | 0 | [L255](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L255-L255) |
| 0xAD00 | appLinks_start | App links and launch | 配件 → 手机 | 0 | [L683](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L683-L683) |
| 0xAD01 | AppLinksUpdate | App links and launch | 手机 → 配件 | 0 | [L684](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L684-L684) |
| 0xAD02 | appLinks_stop | App links and launch | 配件 → 手机 | 0 | [L685](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L685-L685) |
| 0xAD03 | appLinks_requestAppIcons | App links and launch | 配件 → 手机 | 0 | [L686](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L686-L686) |
| 0xAD04 | AppIconResponse | App links and launch | 手机 → 配件 | 0 | [L687](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L687-L687) |
| 0xAE00 | StartPowerUpdates | Power | 配件 → 手机 | 0 | [L415](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L415-L415) |
| 0xAE01 | PowerUpdate | Power | 手机 → 配件 | 0 | [L416](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L416-L416) |
| 0xAE02 | StopPowerUpdates | Power | 配件 → 手机 | 0 | [L417](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L417-L417) |
| 0xAE03 | PowerSourceUpdate | Power | 配件 → 手机 | 5 | [L418](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L418-L418) |
| 0xAE05 | AccessoryPowerUpdate | Power | 配件 → 手机 | 0 | [L431](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L431-L431) |
| 0xAE06 | AccessoryResetBaseCurrent | Power | 配件 → 手机 | 0 | [L432](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L432-L432) |
| 0xB102 | blePairing_accessoryStateUpdateHandler | Other endpoints | 配件 → 手机 | 0 | [L884](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L884-L884) |
| 0xB103 | blePairing_accessoryPairingInfoHandler | Other endpoints | 配件 → 手机 | 0 | [L890](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L890-L890) |
| 0xB105 | blePairing_accessoryPairingDataHandler | Other endpoints | 配件 → 手机 | 0 | [L896](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L896-L896) |
| 0xB107 | blePairing_stopBLEUpdates | Other endpoints | 手机 → 配件 | 0 | [L902](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L902-L902) |
| 0xDA00 | digitalAudio_start | DigitalAudio | 配件 → 手机 | 0 | [L557](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L557-L557) |
| 0xDA01 | DigitalAudioInformationUpdate | DigitalAudio | 手机 → 配件 | 0 | [L558](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L558-L558) |
| 0xDA02 | digitalAudio_stop | DigitalAudio | 配件 → 手机 | 0 | [L560](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L560-L560) |
| 0xEA00 | externalAccessory_openEASession | ExternalAccessory | 手机 → 配件 | 0 | [L534](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L534-L534) |
| 0xEA01 | externalAccessory_closeEASession | ExternalAccessory | 手机 → 配件 | 0 | [L540](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L540-L540) |
| 0xEA02 | requestAppLaunchHandler | External Accessory | 配件 → 手机 | 0 | [L688](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L688-L688) |
| 0xEA03 | externalaccessory_statusEASessionHandler | ExternalAccessory | 配件 → 手机 | 0 | [L546](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L546-L546) |
| 0xFFF0 | GPRMCDataStatusValues | Location | 手机 → 配件 | 0 | [L389](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L389-L389) |
| 0xFFFA | StartLocationInformation | Location | 手机 → 配件 | 0 | [L395](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L395-L395) |
| 0xFFFB | LocationInformation | Location | 配件 → 手机 | 1 | [L401](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L401-L401) |
| 0xFFFC | StopLocationInformation | Location | 手机 → 配件 | 0 | [L408](DiPlay/shared/src/main/java/com/shilapi/xcertplay/iap2/catalog/Iap2Endpoint.kt#L408-L408) |

## 逐条 schema 与双端证据

### 0x0000 — pingHandler

- 功能组：Test；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[BplistCodec.kt:L148](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/BplistCodec.kt#L148-L148)；[BplistCodec.kt:L152](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/BplistCodec.kt#L152-L152)；[BydCallPopupGuard.kt:L103](DiPlay/shared/src/main/java/com/shilapi/xcertplay/hud/BydCallPopupGuard.kt#L103-L103)。
- 手机/发送侧词法证据（不等于已验证 handler）：[BinaryPlist.kt:L333](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/BinaryPlist.kt#L333-L333)；[ConsumerKeys.kt:L107](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L107-L107)；[ConsumerKeys.kt:L114](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L114-L114)。

### 0x0001 — userNotificationHandler

- 功能组：Test；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[BplistCodec.kt:L154](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/BplistCodec.kt#L154-L154)；[NtpClock.kt:L197](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/NtpClock.kt#L197-L197)；[AmbientMusicEnvelope.kt:L24](DiPlay/shared/src/main/java/com/shilapi/xcertplay/media/AmbientMusicEnvelope.kt#L24-L24)。
- 手机/发送侧词法证据（不等于已验证 handler）：[BinaryPlist.kt:L345](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/BinaryPlist.kt#L345-L345)；[BinaryPlist.kt:L425](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/BinaryPlist.kt#L425-L425)；[Iap2Endpoint.kt:L550](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L550-L550)。

### 0x0004 — sendPingAccHandler

- 功能组：Test；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[AudioStream.kt:L249](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AudioStream.kt#L249-L249)；[BplistCodec.kt:L69](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/BplistCodec.kt#L69-L69)；[BplistCodec.kt:L171](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/BplistCodec.kt#L171-L171)。
- 手机/发送侧词法证据（不等于已验证 handler）：[BinaryPlist.kt:L357](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/BinaryPlist.kt#L357-L357)；[Iap2Endpoint.kt:L551](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L551-L551)；[Iap2Endpoint.kt:L619](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L619-L619)。

### 0x0005 — pingAccHandler

- 功能组：Test；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[BplistCodec.kt:L181](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/BplistCodec.kt#L181-L181)；[BplistCodec.kt:L223](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/BplistCodec.kt#L223-L223)。
- 手机/发送侧词法证据（不等于已验证 handler）：[BinaryPlist.kt:L362](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/airplay/BinaryPlist.kt#L362-L362)；[Iap2Endpoint.kt:L552](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L552-L552)；[Iap2Endpoint.kt:L620](GitHub-CarPlay-Projects/carlife-to-carplay/core-iap2/src/main/java/com/carplay/iap2/catalog/Iap2Endpoint.kt#L620-L620)。

### 0x00B0 — oobBtPairing_startPairing

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[AirPlayHid.kt:L120](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlayHid.kt#L120-L120)；[AirPlayHid.kt:L129](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlayHid.kt#L129-L129)。
- 手机/发送侧词法证据（不等于已验证 handler）：[ConsumerKeys.kt:L13](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L13-L13)；[ConsumerKeys.kt:L54](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L54-L54)；[ConsumerKeys.kt:L140](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L140-L140)。

### 0x00B1 — oobBtPairing_accessoryInfoHandler

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[AirPlayHid.kt:L120](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlayHid.kt#L120-L120)；[AirPlayHid.kt:L129](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlayHid.kt#L129-L129)。
- 手机/发送侧词法证据（不等于已验证 handler）：[ConsumerKeys.kt:L13](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L13-L13)；[ConsumerKeys.kt:L54](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L54-L54)；[ConsumerKeys.kt:L141](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L141-L141)。

### 0x00B2 — oobBtPairing_pairingLinkKeyInfo

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[AirPlayHid.kt:L129](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlayHid.kt#L129-L129)。
- 手机/发送侧词法证据：本次词法扫描未定位，不据此断言功能不存在。

### 0x00B3 — oobBtPairing_completionInfoHandler

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[AirPlayHid.kt:L129](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlayHid.kt#L129-L129)。
- 手机/发送侧词法证据（不等于已验证 handler）：[SessionController.kt:L2499](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/SessionController.kt#L2499-L2499)；[ConsumerKeys.kt:L13](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L13-L13)；[ConsumerKeys.kt:L142](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L142-L142)。

### 0x00B4 — oobBtPairing_stopPairing

- 功能组：Other endpoints；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据（不等于已验证 handler）：[AirPlayHid.kt:L129](DiPlay/shared/src/main/java/com/shilapi/xcertplay/airplay/AirPlayHid.kt#L129-L129)。
- 手机/发送侧词法证据（不等于已验证 handler）：[ConsumerKeys.kt:L13](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L13-L13)；[ConsumerKeys.kt:L143](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L143-L143)；[ConsumerKeys.kt:L156](GitHub-CarPlay-Projects/cardeck/app/src/main/java/io/github/shaonialife/cardeck/input/ConsumerKeys.kt#L156-L156)。

### 0x0B00 — oobBtPairing2_startPairing

- 功能组：BLE and OOB pairing；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据：本次词法扫描未定位，不据此断言功能不存在。

### 0x0B01 — oobBtPairing2_accessoryInfoHandler

- 功能组：BLE and OOB pairing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据：本次词法扫描未定位，不据此断言功能不存在。

### 0x0B02 — oobBtPairing2_statusHandler

- 功能组：BLE and OOB pairing；catalog confidence：HIGH。
- 双端角色：配件发送该消息，手机接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据：本次词法扫描未定位，不据此断言功能不存在。

### 0x0B03 — oobBtPairing2_stopPairing

- 功能组：BLE and OOB pairing；catalog confidence：HIGH。
- 双端角色：手机发送该消息，配件接收并按该业务解析。
- 声明级别：只确认端点注册；运行期实现与执行结果需看对应 handler。
- 参数：本地 schema 未细化或有意保留 opaque，不能当作无参数。
- 配件/接收侧词法证据：本次词法扫描未定位，不据此断言功能不存在。
- 手机/发送侧词法证据：本次词法扫描未定位，不据此断言功能不存在。

