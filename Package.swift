// swift-tools-version: 6.2
import PackageDescription
let package = Package(
    name: "XYZRxTools", platforms: [.iOS(.v18)],
    products: [.library(name: "XYZRxTools", targets: ["XYZRxTools"])],
    dependencies: [
        .package(url: "https://github.com/ReactiveX/RxSwift.git", "6.9.0"..<"6.10.0"),
        .package(url: "https://github.com/RxSwiftCommunity/RxDataSources.git", "5.0.0"..<"5.1.0"),
        .package(url: "https://github.com/CoderMJLee/MJRefresh.git", "3.7.9"..<"3.8.0"),
        .package(url: "https://github.com/brandy2015/XYZColor.git", branch: "spm-ios18"),
    ],
    targets: [.target(name: "XYZRxTools", dependencies: [
        .product(name: "RxSwift", package: "RxSwift"),
        .product(name: "RxCocoa", package: "RxSwift"),
        .product(name: "RxDataSources", package: "RxDataSources"),
        .product(name: "MJRefresh", package: "MJRefresh"),
        .product(name: "XYZColor", package: "XYZColor"),
    ], path: "XYZRxTools/Source", swiftSettings: [.defaultIsolation(MainActor.self)]),
        .testTarget(name: "XYZRxToolsTests", dependencies: ["XYZRxTools", .product(name: "RxSwift", package: "RxSwift")])
    ],
    swiftLanguageModes: [.v6]
)
