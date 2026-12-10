// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "YFTelemetryKit",
    platforms: [
        .iOS(.v16),
    ],
    products: [
        .library(
            name: "YFTelemetryKit",
            targets: ["YFTelemetryKit"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "YFTelemetryKit",
            url: "https://github.com/yoofcat/YFTelemetryKit/releases/download/1.0.0/YFTelemetryKit.xcframework.zip",
            checksum: "15468f4c8b89a39fc29b11013f14b8ce7f2f3c7268f12c302e1be7d3074a0b16"
        ),
    ]
)
