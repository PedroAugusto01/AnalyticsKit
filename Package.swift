// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "AnalyticsKit",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_15),
    ],
    products: [
        .library(name: "AnalyticsKit", targets: ["AnalyticsKit"]),
        .library(name: "AnalyticsKitMock", targets: ["AnalyticsKitMock"]),
    ],
    targets: [
        .target(name: "AnalyticsKit"),
        .target(name: "AnalyticsKitMock", dependencies: ["AnalyticsKit"]),
        .executableTarget(name: "AnalyticsKitDemo", dependencies: ["AnalyticsKit"]),
        .testTarget(name: "AnalyticsKitTests", dependencies: ["AnalyticsKit"]),
        .testTarget(name: "AnalyticsKitMockTests", dependencies: ["AnalyticsKitMock"]),
    ]
)
