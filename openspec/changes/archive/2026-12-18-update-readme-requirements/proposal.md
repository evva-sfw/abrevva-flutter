# Proposal

## Why

The README's requirements table no longer matches the package and platform configuration, which can mislead developers choosing a compatible toolchain. Align the published minimum versions with the project configuration.

## What Changes

- Update the README requirements table to reflect the Dart and Flutter constraints, Android SDK levels, Kotlin, and iOS/Swift settings configured by the project.
- Keep the README focused on verified minimum requirements; do not infer an Xcode version unless the repository configuration specifies one.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

None. This is a documentation-only change; no system behavior or specification-level requirements change.

## Impact

- `README.md` requirements table only.
- Source-of-truth configuration includes `pubspec.yaml`, `android/build.gradle`, and `ios/abrevva/Package.swift`.
