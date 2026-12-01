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
            url: "https://github.com/adimpress/imprezia_chat_sdk_ios/releases/download/v0.1.2/ImpreziaChatSDK.xcframework.zip",
            checksum: "23897d6fcaab831cebd1e5bdeb03b2f440b98e408da101721f522326d3a348b9"
        ),
        .target(
            name: "ImpreziaChatSDKDependencies",
            dependencies: [.product(name: "ImpreziaSDK", package: "imprezia_sdk_ios")]
        )
    ]
)
