// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "ImpreziaChatSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "ImpreziaChatSDK", targets: ["ImpreziaChatSDK", "ImpreziaChatSDKDependencies"])
    ],
    dependencies: [
        .package(url: "https://github.com/adimpress/imprezia_sdk_ios.git", from: "0.5.32")
    ],
    targets: [
        .binaryTarget(
            name: "ImpreziaChatSDK",
            url: "https://github.com/adimpress/imprezia_chat_sdk_ios/releases/download/v0.1.3/ImpreziaChatSDK.xcframework.zip",
            checksum: "64ecf2dc73c3666109e0739ba761567ba1406f19fbbb39ac1f51832037724ffe"
        ),
        .target(
            name: "ImpreziaChatSDKDependencies",
            dependencies: [.product(name: "ImpreziaSDK", package: "imprezia_sdk_ios")]
        )
    ]
)
