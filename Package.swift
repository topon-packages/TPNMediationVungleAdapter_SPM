// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TPNMediationVungleAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "TPNMediationVungleAdapter",
            targets: ["TPNMediationVungleAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM.git", from: "6.5.60"),
        .package(url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git", exact: "7.8.0")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkVungleAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkVungleAdapter/70801.2.0/AnyThinkVungleAdapter-70801.2.0.zip",
            checksum: "f38d47c21de23d53e115ada3b270bade712cd210f5c8dde21ca6f2e7e9ca9c4c"
        ),
        .target(
            name: "TPNMediationVungleAdapterTarget",
            dependencies: [
                "AnyThinkVungleAdapter",
                .product(name: "TPNiOS", package: "TPNiOS_SPM"),
                .product(name: "VungleAdsSDK", package: "VungleAdsSDK-SwiftPackageManager")
            ],
            path: "Sources/TPNMediationVungleAdapterTarget"
        )
    ]
)