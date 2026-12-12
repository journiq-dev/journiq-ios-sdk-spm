# Changelog

All notable binary releases of `JourniqSDK` distributed via Swift Package Manager are documented in this file.

## [0.7.0] - 2026-12-12

- Initial binary XCFramework distribution via dedicated Swift Package Manager artifact repository (`journiq-ios-sdk-spm`).
- Includes `ios-arm64` and `ios-arm64_x86_64-simulator` slices built with `BUILD_LIBRARY_FOR_DISTRIBUTION=YES` (module-stable `.swiftinterface`) and full dSYMs.
- Bundles Apple `PrivacyInfo.xcprivacy` declaring `NSPrivacyAccessedAPICategoryUserDefaults` (`CA92.1`).
- Adds binary `JourniqSDK.podspec` parity for CocoaPods consumers.
