// swift-tools-version: 5.9
import PackageDescription

let version = "0.8.0"
let checksum = "a9f96d7a998394838c737c47be34111ee3551b1cde1efd26c2ca7400fe2fea6c"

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
