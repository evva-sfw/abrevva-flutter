# Design

## Context

See `proposal.md` for motivation and `specs/ios-plugin-distribution/spec.md` for the installation contract. Currently `ios/abrevva.podspec` declares `AbrevvaSDK` 3.5.0 and compiles `ios/Classes/**/*`. `pubspec.yaml` advertises Flutter >=3.3.0. The example already has a generated Flutter Swift package and a local package reference in `Runner.xcodeproj`, but also has a `Podfile`, Pods build phases/xcconfigs, and pod-installed Quick, Nimble, SwiftLint, and SwiftFormat. The native code directly imports both `AbrevvaSDK` and `CryptoSwift`. The upstream SDK's published SPM installation documentation identifies `https://github.com/evva-sfw/abrevva-sdk-ios.git`, product `AbrevvaSDK`, and a 4.0.0 lower bound; its distribution manifest supplies CryptoSwift and CocoaMQTT for iOS. Its 4.x APIs may differ from the 3.5.0 calls currently compiled by this plugin.

## Goals / Non-Goals

**Goals:**
- Have Flutter discover exactly one supported iOS packaging path for `abrevva`, with the SDK dependency declared in the plugin package rather than manually by each host.
- Preserve existing Dart/channel behavior while updating native SDK integration and keeping the example's scene-based registration.
- Make the example a clean SPM-based verification target with no example-owned CocoaPods configuration.

**Non-Goals:**
- Requiring all downstream apps to stop using CocoaPods for unrelated Flutter plugins.
- Changing the SDK's package or its 4.x API; adding watchOS/macOS support; changing Android or channel contracts.
- Keeping a second, unmaintainable podspec pointing at the older SDK after the SPM-only transition.

## Decisions

1. **Use Flutter's expected local iOS package layout.** Add `ios/abrevva/Package.swift` with an `abrevva` library/target and a Flutter framework package dependency, following the installed Flutter tooling's `plugin_swift_package_manager/ios.tmpl` convention. Move the four existing Swift files and compatibility helper from `ios/Classes/` into the package target's `Sources/abrevva/` so the package remains self-contained when Flutter copies it. Keep `pubspec.yaml`'s iOS `pluginClass: AbrevvaPlugin` and the same public registration entry point. Remove `ios/abrevva.podspec` after the package works, since Flutter detects pod support by the presence of that file. Alternative: leave sources outside the SPM package or retain a podspec pinned to 3.5.0; the former is fragile under Flutter's package copying and the latter would silently offer diverging behavior/version selection.

2. **Declare native products at the package target.** Declare the upstream GitHub package with a 4.0.0-compatible major-version range (`from: "4.0.0"`) and depend on its iOS `AbrevvaSDK` product. Because this plugin imports `CryptoSwift` directly, add a direct, SDK-compatible CryptoSwift product dependency (or remove direct imports only if a source audit proves they are unused), letting SwiftPM unify the version required by the SDK. Retain iOS 16.0 and Swift 6 compilation settings required by the code/SDK; verify minimum Xcode/Flutter tooling against an actual clean SPM build before updating requirements. Alternative: make host apps add `AbrevvaSDK` manually; rejected because transitive native dependencies belong to the plugin package.

3. **Adapt only the Swift SDK boundary, not the Flutter channel.** Compare the 4.0.0 public API against `AbrevvaBle`, `AbrevvaCrypto`, and `AbrevvaCodingStation`; update changed member names, signatures, isolation, and returned types in those implementations. Preserve `AbrevvaPlugin` registration, channel names, payloads, and error mapping. Use existing Swift tests and add targeted coverage for any changed conversion; report any fundamentally unavailable SDK feature before changing the channel contract. Alternative: rewrite Dart methods to mirror SDK 4.x; rejected because distribution migration need not force an avoidable public API break.

4. **Convert the example as a package consumer.** Retain Flutter's generated package linkage, but remove the example `Podfile`, tracked Pods references, `[CP]` build phases, and Pods xcconfig includes. Add Quick and Nimble as Xcode SPM package products to `RunnerTests` to preserve its current suite; replace Pods-backed SwiftLint/SwiftFormat build phases with documented non-pod developer tooling (or remove automatic phases and provide equivalent optional checks) rather than requiring CocoaPods to build. Check each example plugin (`integration_test`, `permission_handler_apple`) for SPM manifests and upgrade/replace a remaining pod-only dependency if necessary to meet the clean example requirement. Alternative: keep mixed package managers in the example; valid for downstream apps, but it would not test a pod-free reference installation.

5. **Make the compatibility cut explicit.** Update `pubspec.yaml`'s Flutter lower bound to the earliest verified release with the required iOS SPM plugin support, and document how to enable Flutter SPM (`flutter config --enable-swift-package-manager`) and migrate an existing iOS Xcode project. Document that Podfile removal applies to apps only when all their plugins support SPM; mark the plugin-only packaging break in `CHANGELOG.md` and update Xcode/Swift minimums if SDK 4 demands it. Alternative: leave the old minimum versions as-is; rejected because installs would appear supported but fail to link on older toolchains.

## Risks / Trade-offs

- [SDK 4.0.0 changes or binary framework constraints break plugin compilation] → Check the released SDK package and compile all source and tests early; isolate SDK-specific adaptations and stop for approval if any Flutter-facing behavior cannot be preserved.
- [SwiftPM package identity or CryptoSwift version conflict prevents resolution] → Resolve the exact public release, inspect the upstream manifest, and run a fresh Xcode package resolution; declare direct imports explicitly rather than relying on re-exported modules.
- [Old Flutter versions or disabled SPM make the plugin disappear] → Raise and document the verified Flutter floor and give an actionable enable/migration path; do not leave a stale podspec as a misleading fallback.
- [Another example dependency requires Pods] → Verify each generated plugin package and either migrate that dependency or explicitly identify the blocker before declaring the example pod-free.
- [Removing Pods-backed tooling reduces automatic formatting checks] → Replace its invocation with documented SwiftLint/SwiftFormat checks outside the app build, without formatting unrelated legacy files.

## Migration Plan

1. Land the SPM package and SDK 4.x adaptations, verify Flutter discovers and registers it, then remove the plugin podspec and old source path in the same release.
2. Convert the example test/tool dependencies and Runner project to SPM-only, remove stale Pods integration, and validate a clean `flutter pub get`, iOS Debug build, native simulator tests, and Dart tests. Exercise registration through the scene-based startup path.
3. Publish documentation and release notes together with the breaking plugin release; consumers enable SPM and update Xcode/Flutter as documented before upgrading. Hosts may keep their own Podfile only for unrelated pod-only dependencies.
4. If rollout must be reversed, pin the previous plugin release (and its SDK 3.5.0 pod integration); do not attempt to install SDK 4.x through the removed CocoaPods route.
