# Proposal

## Why

The current Dart implementation under `lib/` does not consistently follow the repository's Dart structure, dartdoc, and test standards: implementation files sit beside the package entry point, many declarations lack documentation, platform-channel data and errors are exposed without a clean typed boundary, and the existing channel tests do not consistently verify contract arguments or cleanup. A major-version cleanup can make the package easier to maintain by introducing a documented plugin-owned exception API and aligning implementation and tests with the repository's rules.

## What Changes

- Organize implementation behind the package's public entry point in `lib/src/`, separating public API, platform interfaces, channel adapters, and parameter/value types along cohesive responsibilities.
- Add accurate Dart doc comments to declarations that require them, and ensure function comments document parameters, return values, and errors according to the standards.
- Strengthen and reorganize tests to mirror the library structure, cover public API delegation and channel method/argument and decoding/error behavior, and clean up mocked handlers and asynchronous resources.
- **BREAKING:** Preserve the native channel contract while replacing leaked `PlatformException` failures with documented plugin-owned exception types for the major release. Do not introduce unrelated behavior changes or dependencies.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

None. This change does not add a new system capability; it deliberately changes the Dart package API and error semantics as a major-version cleanup. The change opts out of specs via `skip_specs: true`.

## Impact

- Dart package implementation and exports in `lib/`.
- Dart tests in `test/` and any required test-only setup.
- Dart public error behavior changes to expose plugin-owned exceptions; native code and channel names/methods/arguments remain unchanged.
