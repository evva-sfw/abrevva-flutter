# Tasks

## 1. Establish the internal Dart module structure

- [x] 1.1 Move the public facades, platform interfaces, channel adapters, and value types into cohesive `lib/src/` files; explicitly export the supported API from `lib/abrevva.dart`, and verify the package example imports compile without changing the exported API.
- [x] 1.2 Update all internal imports and repository consumers of moved Dart files; verify no internal or example imports depend on implementation files outside the package entry point.

## 2. Conform implementation and documentation

- [x] 2.1 Keep Flutter service imports and raw platform payload decoding in the channel layer, validate payloads into typed values, and translate method/event `PlatformException` failures and malformed replies into documented plugin-owned exceptions while preserving native channel names/methods/keys; verify focused tests assert method-channel contracts, decoding, and error mappings.
- [x] 2.2 Add or correct required Dartdoc across changed public and internal declarations, including complete function parameter/return/error semantics; verify with `flutter analyze` and review against the Dart doc-comment standards.
- [x] 2.3 Review changed functions and types for structure, layering, null safety, async cleanup, and error-handling conformance; verify with `flutter analyze` and document any blocked behavior/API conflicts rather than silently changing contracts.

## 3. Conform and verify tests

- [x] 3.1 Split and relocate tests to mirror the final `lib/` structure; add public API fake-platform tests for delegation and verify those tests pass with `flutter test test/src/abrevva_public_api_test.dart`.
- [x] 3.2 Strengthen channel tests to assert each supported method's method name, argument keys/values, typed decoding and established error behavior; reset mocked binary-messenger handlers and await/cancel asynchronous resources, then verify the channel test suite passes.
- [x] 3.3 Run `dart format .`, `flutter analyze`, and the full `flutter test` suite from the repository root; resolve regressions and report the command results. Formatting and tests pass. Analysis has no errors/warnings; it reports two existing deprecation infos for `package:flutter/material.dart` in the example app files. `dart format .` also reformatted `example/test/widget_test.dart`.
