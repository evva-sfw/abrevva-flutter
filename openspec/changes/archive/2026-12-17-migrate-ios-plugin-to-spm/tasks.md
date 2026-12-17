# Tasks

## 1. Plugin packaging and SDK 4 integration

- [x] 1.1 Add `ios/abrevva/Package.swift` and move Swift sources into its package target; verify Flutter detects `abrevva` as SPM-compatible and that package resolution selects the upstream `AbrevvaSDK` 4.x product plus any directly imported CryptoSwift module.
- [x] 1.2 Compare the released SDK 4.0.0 public interfaces with `AbrevvaBle`, `AbrevvaCrypto`, and `AbrevvaCodingStation`; adapt changed calls/types/isolation and verify the package compiles while preserving existing channel payloads and errors.
- [x] 1.3 Add or update focused native tests for SDK-boundary conversions/registration affected by 4.x; verify those tests pass in the SPM-linked example and that the existing Dart channel tests pass with `flutter test`.
- [x] 1.4 Remove `ios/abrevva.podspec` and obsolete `ios/Classes/` copies once SPM compilation succeeds; verify Flutter reports no CocoaPods support for this plugin and no stale SDK 3.5.0 references remain in active iOS packaging.

## 2. Example iOS migration

- [x] 2.1 Verify SPM compatibility of `integration_test` and `permission_handler_apple` in the example; address any pod-only dependency and verify Flutter's generated iOS plugin package lists every required plugin without a Pod target.
- [x] 2.2 Replace the example's Quick/Nimble Pods with SPM package products on `RunnerTests`, remove Pods-backed formatting phases in favor of documented non-pod checks, and verify `AbrevvaCryptoTests` runs under the simulator scheme.
- [x] 2.3 Remove the example `Podfile`, Pods frameworks/build phases/base configurations and xcconfig includes; verify clean `flutter pub get` and `flutter build ios --debug --no-codesign` from `example/` succeed without `pod install`.
- [x] 2.4 Verify example app launch and `AbrevvaPlugin` registration through the existing scene-based lifecycle on a simulator, plus `xcodebuild test -workspace Runner.xcworkspace -scheme Runner -destination 'platform=iOS Simulator,name=<available simulator>'` from `example/ios/`; confirm no Pods integration is required by the test target.

## 3. Consumer migration and integration checks

- [x] 3.1 Set `pubspec.yaml` and README Flutter/Xcode/Swift minimums to values validated by the SPM build, document SPM enablement and migration from a CocoaPods-only host including mixed-manager hosts, and verify each documented step matches the example setup.
- [x] 3.2 Record the breaking iOS packaging/SDK upgrade and rollback-to-previous-release advice in `CHANGELOG.md`; verify it explicitly distinguishes plugin CocoaPods removal from unrelated host pods.
- [x] 3.3 From a clean checkout or cleared generated iOS dependency state, rerun Flutter iOS Debug build, native simulator tests, and `flutter test`; confirm the resolved SDK is 4.x, plugin channel registration works, and no `abrevva` or `AbrevvaSDK` Pod is installed.
