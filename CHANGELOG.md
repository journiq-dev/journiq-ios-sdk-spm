# Changelog

All notable binary releases of `JourniqSDK` distributed via Swift Package Manager are documented in this file.

## [0.8.0] - 2026-12-15

- **Designed in-app messages**: messages built in the Journiq design studio (`displayType == "custom_html"`) are rendered by the SDK in a `WKWebView`, using the layout chosen in the dashboard (center modal, bottom sheet, top/bottom banner or fullscreen).
- `Journiq.notifications.autoPresentDesignedMessages` (default `true`), `present(_:)`, `presentPendingDesignedMessage()` and `designedMessageActionHandler`.
- `InAppNotification` gains `html`, `layout` (`InAppLayout`) and `isCustomHtml`.
- Also includes `trackScreenView(screenName:metadata:)` (0.6.3) and the 0.4.0 deferred deep link and universal link changes for binary consumers.

## [0.7.0] - 2026-12-12

- Initial binary XCFramework distribution via dedicated Swift Package Manager artifact repository (`journiq-ios-sdk-spm`).
- Includes `ios-arm64` and `ios-arm64_x86_64-simulator` slices built with `BUILD_LIBRARY_FOR_DISTRIBUTION=YES` (module-stable `.swiftinterface`) and full dSYMs.
- Bundles Apple `PrivacyInfo.xcprivacy` declaring `NSPrivacyAccessedAPICategoryUserDefaults` (`CA92.1`).
- Adds binary `JourniqSDK.podspec` parity for CocoaPods consumers.
