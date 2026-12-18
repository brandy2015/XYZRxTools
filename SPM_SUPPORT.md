# XYZRxTools SwiftPM support / 支持说明
iOS/iPadOS 18+; Swift 6 language mode, Swift tools 6.2+. Select branch `main` in Xcode Add Package Dependencies.

```swift
.package(url: "https://github.com/brandy2015/XYZRxTools.git", branch: "main")
.product(name: "XYZRxTools", package: "XYZRxTools")
// source:
import XYZRxTools
```

- Resolved in the smoke host: RxSwift/RxCocoa 6.9.1, RxDataSources 5.0.2, MJRefresh 3.7.9 and XYZColor at branch `main`. No standalone package resources.
- Compression uses an Rx background subscription scheduler; photos callbacks are delivered on Rx MainScheduler. Keep the Pod installation path; do not link both in one app.
- M6-2 Xcode 27.3 / Swift 6.4.4: Swift 6 consumer build for iOS 18.0 deployment target, and synthetic-image JPEG compression test 1/1 on iOS 27.3 simulator.
- 未验证 iOS 18 真机、照片权限、MJRefresh 交互、Pods 宿主回归、GitHub Hosted CI 或正式归档。

## Distribution policy

Only SwiftPM on `main` is maintained. Prior CocoaPods releases and tags are unchanged; [pre-cutover source](https://github.com/brandy2015/XYZRxTools/tree/f599b13b44a473bdead04fb0dd86a7815869953f). No CocoaPods release is part of this cutover.
