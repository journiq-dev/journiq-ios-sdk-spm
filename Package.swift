// swift-tools-version: 5.9
import PackageDescription

let version = "0.7.0"
let checksum = "9c4c814c4a2cb9c0c7198717f3cbe5c9af6e6385e8cac9545b2228b8c0671554"

let package = Package(
    name: "JourniqSDK",
    platforms: [
        .iOS(.v14),
    ],
    products: [
        .library(
            name: "JourniqSDK",
            targets: ["JourniqSDK"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "JourniqSDK",
            url: "https://github.com/journiq-dev/journiq-ios-sdk-spm/releases/download/\(version)/JourniqSDK.xcframework.zip",
            checksum: checksum
        ),
    ]
)
