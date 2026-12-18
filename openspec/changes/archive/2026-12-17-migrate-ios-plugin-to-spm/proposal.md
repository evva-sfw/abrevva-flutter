# Proposal

## Why

The iOS plugin currently depends on `AbrevvaSDK` 3.5.0 through CocoaPods, while the upstream SDK's 4.0.0 release is distributed only through Swift Package Manager (SPM). The plugin needs an SPM-native distribution path to consume supported SDK releases without requiring downstream apps to install its iOS dependency through CocoaPods.

## What Changes

- Add a Flutter-discoverable iOS Swift package that builds and registers the existing native plugin and resolves the upstream `AbrevvaSDK` 4.0.0+ SPM product and required modules.
- **BREAKING**: Drop this plugin's CocoaPods distribution in favor of SPM; iOS host apps must enable Flutter's SPM integration, while unrelated CocoaPods-only Flutter plugins may still require CocoaPods in the host app.
- Adapt iOS SDK call sites and native tests to any 4.0.0 API differences without intentionally changing existing Flutter method/event channel contracts.
- Migrate the example iOS app and its native test/tool dependencies away from its own Podfile, Pods references, and pod-based scripts; document the upgrade steps, prerequisites, and compatibility boundary.
- Leave the Android implementation and public Dart API unchanged except for any minimum Flutter version metadata needed to support the new iOS installation path.

## Capabilities

### New Capabilities
- `ios-plugin-distribution`: Defines how a Flutter iOS app resolves and registers the plugin through SPM, which SDK version it uses, and the supported migration path from CocoaPods.

### Modified Capabilities
- None. The existing `example-ios-lifecycle` requirements remain unchanged: the example must still launch and register its plugin after migration.

## Impact

Affects `ios/` packaging and Swift source, `pubspec.yaml` compatibility metadata, `example/ios/` project configuration and tests, iOS build/test workflows, `README.md`, and release notes. Removing the plugin podspec means existing CocoaPods-only iOS consumers cannot upgrade without enabling Flutter SPM. The example currently also uses Pods for Quick, Nimble, SwiftLint, and SwiftFormat, and another Flutter dependency (`permission_handler_apple`) may still require CocoaPods until separately migrated; these must be accounted for in validation rather than assuming removal of this plugin's podspec alone makes the entire app pod-free.
