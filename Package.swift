// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ADG-Maio-iOS-Adapter",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "ADGMaioAdapter",
            type: .static,
            targets: ["ADGMaioAdapterTarget"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/AdGeneration/ADG-iOS-SDK.git",
            "2.43.0"..<"7.0.0"
        ),
        .package(
            url: "https://github.com/imobile/MaioSDK-v2-iOS",
            exact: "2.2.4"
        ),
    ],
    targets: [
        .target(
            name: "ADGMaioAdapterTarget",
            dependencies: [
                .target(name: "ADGMaioAdapter"),
                .product(name: "ADG", package: "ADG-iOS-SDK"),
                .product(name: "MaioSDK", package: "MaioSDK-v2-iOS"),
            ],
            path: "ADGMaioAdapterTarget"
        ),
        .binaryTarget(
            name: "ADGMaioAdapter",
            url: "https://github.com/AdGeneration/ADG-Maio-iOS-Adapter/releases/download/2.2.400/ADGMaio.xcframework.zip",
            checksum: "4553135a1f4e35464853ce609f568964c4a8be6ccc5d7a78148205cbcc903f12"
        ),
    ]
)
