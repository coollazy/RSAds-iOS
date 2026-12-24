# RSAds iOS SDK

在自己的 iOS App 播放你在 [RSAds](https://rsads.venwu.com) 上傳的廣告。iOS 15 以上，支援 SwiftUI 和 UIKit，GIF、動態 WebP 動畫會動（WebP 0.1.3 起），0.2.0 起支援影片素材（MP4），0.2.1 起輪播換下一則有交叉淡化、低數據模式只顯示備用圖、附隱私清單，0.3.0 起測試流量（TestFlight、Xcode 直接裝、模擬器）另外記、不混進正式數字，0.4.0 起播影片廣告不會暫停使用者正在聽的音樂，0.5.0 起版位被重建時接著播同一則，0.5.1 補齊隱私清單。

## 安裝（Swift Package Manager）

Xcode → File → Add Package Dependencies… → 貼上：

```
https://github.com/coollazy/RSAds-iOS
```

或寫在 `Package.swift`：

```swift
.package(url: "https://github.com/coollazy/RSAds-iOS", from: "0.5.1")
```

## 使用

先到 [RSAds](https://rsads.venwu.com) 登記你的 App，拿到 App ID。

```swift
import RSAds

// App 啟動時（只要一次）
RSAds.start(appID: "app-xxxxxxxxxxxx")

// SwiftUI
RSSlot(size: .s320x50)

// UIKit
let slot = RSSlotView(size: .s300x250)
slot.onLoad = { filled in /* true = 有廣告；false = 沒有可播的廣告，版位已自動隱藏 */ }
view.addSubview(slot)

// 想馬上換一則（例如下拉更新）才需要呼叫，平常版位會自己輪播
slot.reload()
```

尺寸：`.s320x50`（手機細長條）、`.s320x100`（手機大長條）、`.s300x250`（方塊）、`.s728x90`（電腦版橫幅）。只會播同尺寸的廣告。

- 顯示：圖片載好才出現版位和右上角「廣告」小標；載入中、沒有可播的廣告時，版位自動收起（0.1.2 起）
- 輪播（0.1.2 起）：秒數在 [RSAds](https://rsads.venwu.com) 後台每個 App 的「修改設定」裡設定（預設 60 秒、最短 30 秒、可設不輪播），App 程式不用寫。只在版位至少一半看得到、App 在前景時計時；新圖先載好才換，不會連續換到同一則（只有一則時除外）
- 重建接著播（0.5.0 起）：App 重新整理畫面、換頁再回來而把版位拆掉重建時，同尺寸的新版位接著播原本那則，秒數和影片位置都從剛才的地方接著算，曝光一則只算一次。同時在畫面上的兩個同尺寸版位各記各的。App 重開，或超過 30 分鐘沒被看到，才重新拿一則。App 不用改程式；從舊版升上來，曝光數可能下降（以前每次重建都會多算）
- 沒有可播的廣告時，照同樣秒數定時再問，平台一有廣告就自己出現
- `onLoad`：第一次拿到結果一定叫一次；之後只有「有 ↔ 沒有」改變時才叫，換成另一則不叫。可以用來決定要不要放自己的備用內容
- 曝光：每一則都要版位至少一半在畫面上、連續 1 秒才算一次
- 點擊：用系統瀏覽器開啟廣告網址，點擊數由平台記錄
- 版位右上角會自動顯示「廣告」小標（0.1.1 起），不用自己加
- 輪播淡化（0.2.1 起）：換下一則時新的約 0.3 秒淡入蓋過舊的，中間不閃白，版位大小不變；第一次出現、收起來不加動畫。系統開了「減少動態效果」時直接換。淡化中點到的就是新的那則，曝光從換上那一刻起算

## 影片素材（0.2.0 起）

在 [RSAds](https://rsads.venwu.com) 上傳的影片廣告（H.264 MP4、沒有聲音），App 程式不用改，升到 0.2.0 就會播。

- 靜音循環播放：影片一律靜音、播完從頭接著播
- 先顯示備用圖：影片素材都附一張備用圖。版位先顯示備用圖（跟圖片一樣載好才出現版位和「廣告」小標），影片第一格出來才蓋上去；影片載不到、播不了就一直停在備用圖
- 聲音：平台只收沒有聲音軌的影片，播放一律靜音。0.2.0～0.3.0 完全不碰 `AVAudioSession`，但 App 還是 iOS 預設聲音模式時，影片一播會暫停使用者正在聽的音樂；0.4.0 起修好，見下面「聲音」
- 版位不到一半在畫面上、App 進背景時暫停，回來續播
- 點擊、曝光、輪播規則跟圖片一樣
- 舊版（0.1.x）不會拿到影片，平台會改給備用圖，照樣播得出來
- 省流量（0.2.1 起）：使用者在系統設定開了「低數據模式」時，影片素材只顯示備用圖、不下載影片；曝光、點擊、輪播照常。只是用行動網路不算，照常播影片
- `RSItem` 多了 `type`、`video`、`poster`、`videoWidth`、`videoHeight`（都是選填）和 `isVideo`

## 聲音（0.4.0 起）

廣告影片一律靜音，但 iOS 的播放器一播就會啟用 App 的 audio session；App 還是 iOS 預設的聲音模式（`soloAmbient`）時，這會把使用者正在聽的音樂、Podcast（例如 Spotify）暫停。0.4.0 起 SDK 這樣處理：

- App 還是 iOS 預設聲音模式時，SDK 在播影片前把 category 切成 `ambient`（可以跟其他 App 的聲音混在一起，一樣遵守靜音鍵），不會暫停使用者正在聽的音樂。切過去就不切回來
- App 自己設過 category（例如 `playback`、`playAndRecord`、`ambient`）的，SDK 一律不動
- 只有播影片廣告時才會處理，只放圖片廣告的 App 完全不受影響
- 想完全自己管 audio session：在第一個廣告出現前設

```swift
RSAds.managesAudioSession = false // 預設 true；false 時 SDK 完全不碰 AVAudioSession
```

## 測試流量（0.3.0 起）

平台把曝光、點擊分成「正式」和「測試」兩邊記，後台報表分開顯示，開發、測試時看到的廣告不會灌進正式數字。

- **只有從 App Store 下載安裝的算正式**；TestFlight、用 Xcode 直接裝到手機（含 Ad Hoc、企業版）、模擬器都算測試
- SDK 執行時自己判斷安裝來源，App 不用寫任何東西（不是看 `#if DEBUG`）。判斷順序：模擬器 → App 裡有 `embedded.mobileprovision` → iOS 16 以上用 StoreKit 2 `AppTransaction` 的 `environment`（最多等 3 秒）→ 退回看 `appStoreReceiptURL` 是不是 `sandboxReceipt`。都判斷不出來時算正式，避免把真的使用者算成測試
- 整個 App 只判斷一次；`RSAds.start` 時在背景開始判斷。測試時 SDK 拿廣告、曝光、點擊的網址會加 `env=t`
- 舊版 SDK（0.2.1 以前）不帶這個標記，全部算正式

想自己指定（例如在模擬器上看正式的樣子，或把某個內部版本整個當測試）：

```swift
RSAds.start(appID: "app-xxxxxxxxxxxx", traffic: .production) // 一律正式；.test 一律測試；預設 .automatic 自動判斷
let isTest = await RSAds.isTestTraffic()                      // 目前算不算測試
```

`start(appID:baseURL:traffic:)` 的 `baseURL` 平常不用給。

跟隱私清單的關係：`env=t` 只說明「這是不是測試安裝」，不帶任何裝置識別碼或個人資料；判斷用的 `AppTransaction`、`appStoreReceiptURL`、看 App 裡有沒有 `embedded.mobileprovision` 都不是 Apple 列為「需要理由的 API」，所以不用為了測試標記另外宣告。

## 隱私清單（0.2.1 起）

XCFramework 裡附了 `PrivacyInfo.xcprivacy`，Xcode 產生 App 的隱私報告時會自動算進去：

- 不追蹤（NSPrivacyTracking＝否、沒有追蹤網域）；不讀 IDFA／IDFV 或任何裝置識別碼，不需要為了 RSAds 跳 App Tracking Transparency 詢問
- 收集「廣告資料」（曝光、點擊），用途是第三方廣告、開發者自己的廣告、分析。平台上有開發者自己的產品，也有其他品牌的合作商品
- 收集「概略位置」（0.5.1 起宣告），用途是分析、App 功能（分辨異常流量）。SDK 不讀 GPS、不要求定位權限，是伺服器由連線 IP 推算國家、城市，不拿來投放廣告
- 兩項都不連結使用者身分、不用於追蹤
- 平台會逐筆保存 90 天：曝光存時間、廣告、App、IP、電信業者、國家、城市、系統、User-Agent；點擊存時間、廣告、App、每天更換的網路雜湊（不存 IP）、電信業者、國家、系統
- 沒有用到需要理由的 API

送審時 App Store Connect「App 隱私權」問卷，RSAds 這部分這樣勾（App 自己或其他 SDK 收的資料另外加）：

1. 是否從此 App 收集資料 → **是**
2. 資料類型 → 勾兩項：**使用狀況資料 → 廣告資料**、**位置 → 概略位置**
3. 用途
   - 廣告資料 → **第三方廣告**、**開發者的廣告或行銷**、**分析**
   - 概略位置 → **分析**、**App 功能**
4. 與使用者身分連結 → 兩項都 **否**
5. 用於追蹤 → 兩項都 **否**

0.5.0 以前的清單少寫了第三方廣告和概略位置，但平台收的資料一樣，用舊版的 App 問卷也照上面勾。

## 版本

見 [Releases](https://github.com/coollazy/RSAds-iOS/releases)。本套件以編譯好的 XCFramework 發布。
