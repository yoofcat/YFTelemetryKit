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
            url: "https://github.com/yoofcat/YFTelemetryKit/releases/download/1.0.1/YFTelemetryKit.xcframework.zip",
            checksum: "4ade909fb60832af318d08098de4edf19a3eb760d977dd700ad3e9a4e3d9ff8d"
        ),
    ]
)
