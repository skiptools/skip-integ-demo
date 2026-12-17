// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "skip-integ-demo",
    defaultLocalization: "en",
    platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v16), .watchOS(.v10), .macCatalyst(.v16)],
    products: [
        .library(name: "SkipIntegDemo", type: .dynamic, targets: ["SkipIntegDemo"]),
    ],
    dependencies: [
        .package(url: "https://github.com/skiptools/skip.git", from: "1.1.24"),
        .package(url: "https://github.com/skiptools/skip-foundation.git", from: "1.0.0"),
        .package(url: "https://github.com/skiptools/skip-fuse.git", "0.0.0"..<"2.0.0"),
        .package(url: "https://github.com/skiptools/skip-bridge.git", "0.0.0"..<"2.0.0"),
    ],
    targets: [
        .target(name: "SkipIntegDemo", dependencies: [
            .product(name: "SkipFoundation", package: "skip-foundation"),
            .product(name: "SkipFuse", package: "skip-fuse"),
            .product(name: "SkipBridge", package: "skip-bridge"),
        ], plugins: [.plugin(name: "skipstone", package: "skip")]),
        .testTarget(name: "SkipIntegDemoTests", dependencies: [
            "SkipIntegDemo",
            .product(name: "SkipTest", package: "skip")
        ], plugins: [.plugin(name: "skipstone", package: "skip")]),
    ]
)
