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
            url: "https://github.com/adimpress/imprezia_chat_sdk_ios/releases/download/v0.1.5/ImpreziaChatSDK.xcframework.zip",
            checksum: "72eec5a1fb1e0aa7d9667cf09891207ea07139ef93f3c9155933a3c5d5a8d7ac"
        ),
        .target(
            name: "ImpreziaChatSDKDependencies",
            dependencies: [.product(name: "ImpreziaSDK", package: "imprezia_sdk_ios")]
        )
    ]
)
