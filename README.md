# Journiq iOS SDK (Swift Package Manager)

Official prebuilt binary (`JourniqSDK.xcframework`) distribution repository for the [Journiq](https://getjourniq.com) iOS SDK — deep linking, deferred deep links, attribution, event tracking, push notifications, and in-app messaging.

## Requirements

- **iOS 14.0+**
- **Swift 5.9+** (module-stable `.swiftinterface`)
- **Xcode 15+**

## Installation

### Swift Package Manager (Xcode)

1. In Xcode, open **File → Add Package Dependencies…**
2. Enter the artifact repository URL:
   ```
   https://github.com/journiq-dev/journiq-ios-sdk-spm
   ```
3. Choose **Up to Next Major Version** from `0.7.0`
4. Add **JourniqSDK** to your app target

### Swift Package Manager (`Package.swift`)

```swift
dependencies: [
    .package(url: "https://github.com/journiq-dev/journiq-ios-sdk-spm", from: "0.7.0"),
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "JourniqSDK", package: "journiq-ios-sdk-spm"),
        ]
    ),
]
```

### CocoaPods (Binary XCFramework)

```ruby
pod 'JourniqSDK', '~> 0.7.0'
```

## Quick Start

```swift
import JourniqSDK

@main
struct MyApp: App {
    init() {
        Journiq.configure(apiKey: "jq_pub_your_public_key")
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .onOpenURL { url in
                    Task {
                        if let resolved = try? await Journiq.deepLinks.resolveUniversalLink(url) {
                            // Navigate using resolved.deepLinkPath and resolved.parameters
                        }
                    }
                }
        }
    }
}
```

## Privacy Manifest & dSYMs

- **Privacy Manifest:** `PrivacyInfo.xcprivacy` (declaring `NSPrivacyAccessedAPICategoryUserDefaults` reason `CA92.1`) is bundled inside every `JourniqSDK.framework` slice.
- **Architectures:** `ios-arm64` (devices) and `ios-arm64_x86_64-simulator` (Apple Silicon & Intel simulators).
- **Crash Symbolication:** Full `.dSYM` bundles are included inside `JourniqSDK.xcframework`.

## Documentation

Full guides and API reference are available at [docs.getjourniq.com](https://docs.getjourniq.com).

## License

MIT — see [LICENSE](./LICENSE).
