# YFTelemetryKit

Yoofcat iOS / iPadOS（**iOS 16.0+**）通用埋点 SDK 的官方 Swift Package 二进制分发仓库。

> 本仓库由主仓库 `yoofcat/yoofcat-telemetry` 通过 GitHub Actions 自动同步发布，请勿手工修改 `Package.swift` 中的二进制 URL 与 `checksum`。

## 安装（Xcode / Swift Package Manager）

在 Xcode 中选择 **File → Add Package Dependencies...**，输入仓库地址：

```text
https://github.com/yoofcat/YFTelemetryKit.git
```

或在 `Package.swift` 中添加依赖：

```swift
dependencies: [
    .package(url: "https://github.com/yoofcat/YFTelemetryKit.git", from: "1.0.0"),
]
```

## 快速接入

### 1. App 启动初始化

使用预编译二进制库时，请在宿主 App 侧通过 `#if DEBUG` 显式传入 `buildEnvironment` 与 `authMode`（以隔离 Debug 与 Release 的 App Attest 密钥槽位）：

```swift
import YFTelemetryKit

#if DEBUG
let buildEnv: TelemetryBuildEnvironment = .debug
let authMode: TelemetryAuthMode = .automatic(
    testToken: ProcessInfo.processInfo.environment["YF_TEST_TOKEN"]
)
#else
let buildEnv: TelemetryBuildEnvironment = .release
let authMode: TelemetryAuthMode = .appAttest
#endif

YFTelemetry.configure(TelemetryConfiguration(
    endpoint: URL(string: "https://telemetry.yoofcat.com")!,
    authMode: authMode,
    buildEnvironment: buildEnv
))
```

### 2. SwiftUI 页面与模块打点

```swift
struct LibraryView: View {
    @State private var appearedAt = Date()

    var body: some View {
        ScrollView {
            BannerCard()
                .telemetryModuleView("promo_banner", exposureKey: "banner_top")
            PlayButton()
        }
        .telemetryPage(
            "library_home",
            disappearDurationMs: {
                Int64(Date().timeIntervalSince(appearedAt) * 1000)
            }
        )
        .onAppear { appearedAt = Date() }
    }
}

struct PlayButton: View {
    @Environment(\.telemetryPage) private var page

    var body: some View {
        Button("开始") {
            page.trackMC(moduleID: "game_card", targetID: "play_btn")
        }
    }
}
```

### 3. UIKit 页面与模块打点

```swift
final class LibraryViewController: UIViewController {
    private var appearedAt: Date?

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        appearedAt = Date()
        telemetryPageDidAppear("library_home")
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        let durationMs = appearedAt.map { Int64(Date().timeIntervalSince($0) * 1000) }
        telemetryPageDidDisappear(durationMs: durationMs)
    }

    func collectionView(_ cv: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        telemetryTrackMV(
            moduleID: "game_card",
            exposureKey: "\(indexPath.section)-\(indexPath.item)"
        )
    }

    @objc private func onTapPlay() {
        telemetryTrackMC(moduleID: "game_card", targetID: "play_btn")
    }
}
```

### 4. 隐私总开关

```swift
// 用户关闭“匿名诊断与使用统计”
YFTelemetry.shared.setEnabled(false, clearPendingEvents: true)
```

## 当前版本

- 最新版本：`1.0.0`
- 最低支持：`iOS 16.0`
- 内置 `PrivacyInfo.xcprivacy`，零第三方依赖。
