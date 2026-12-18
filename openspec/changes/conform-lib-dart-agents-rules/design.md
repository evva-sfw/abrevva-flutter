# Design

## Context

See `proposal.md` for motivation. The Dart package currently exposes its entry point, platform interfaces, channel implementations, and value types as top-level files under `lib/`. The plugin has one large channel test file and existing dependencies for Flutter tests and mocktail. The repository requires the package entry file to be the sole public export, implementation under `lib/src/`, typed channel boundaries, documented declarations, mirrored tests, and no added test framework without approval.

## Goals / Non-Goals

**Goals:**
- Establish the package entry file as a deliberate export surface and place internal implementation under `lib/src/` by feature/responsibility.
- Preserve method-channel names, method names, argument keys, and success result shapes while explicitly revising Dart error behavior for the major release.
- Add documentation and tests that capture the current contracts, identify malformed platform responses, and exercise API delegation and channel interaction.
- Keep the change bounded to Dart package code and tests; use the current Flutter test and mocktail stack.

**Non-Goals:**
- Redesigning the plugin API, changing the native channel contract, or adding new capabilities.
- A broad rework of native code or unrelated example-app Dart code.
- Changing native channel names, methods, argument keys, or success payload shapes.
- Redesigning native error codes as part of this Dart-side change.

## Decisions

1. **Keep compatibility through the package entry point.** Relocate implementation files into `lib/src/` and have `lib/abrevva.dart` export the established public types and facades explicitly. Internal imports should target `src/`; legacy direct imports of implementation paths are not treated as the supported package API, but avoid unnecessary file/API renames when compatibility can be retained. This follows the plugin entry-layer rule while avoiding native-facing changes.
   - Alternative: leave all files at the `lib/` root and only add exports. Rejected because it retains implementation as de facto public surface and does not meet the required structure.

2. **Separate channel decoding from public API and domain/value types.** Keep Flutter service imports and raw platform payload mapping confined to channel adapters. Map successful results to typed models at the boundary and avoid passing raw maps or Flutter platform exceptions through higher layers. Add a sealed plugin exception hierarchy and translate `PlatformException` at method/event channel boundaries, retaining native code, message, details, the original exception, and the original stack trace as diagnostic context. Map malformed payloads to a typed response exception. Public API methods and callbacks must not expose Flutter framework exceptions.
   - Alternative: preserve leaked `PlatformException` values or translate all failures to one untyped plugin exception. Rejected because the former breaks the plugin boundary and the latter loses actionable error categories for callers.

3. **Test behavior at both plugin boundaries.** Organize tests to mirror the final Dart library structure. Use binary-messenger channel tests to assert exact method/argument contracts and typed result/error behavior, and fake platform implementations to verify public API delegation. Reuse existing `flutter_test` and `mocktail`, resetting channel handlers and awaiting/cancelling asynchronous resources in teardown.
   - Alternative: retain only the current broad test file and its call-occurrence assertions. Rejected because it does not verify the channel contract with enough precision and does not mirror the implementation.

4. **Document semantics, not boilerplate.** Add dartdoc to declarations requiring comments, with function comments reflecting actual parameter, return, and error semantics. Use one-line documentation for data-only types and constants, and behavior-level comments for behavior-bearing types. Avoid asserting unsupported details about native/platform behavior.
   - Alternative: add generic summaries to every method without documenting semantics. Rejected because it would not satisfy the repository's documentation standard.

## Risks / Trade-offs

- [Moving implementation files can break consumers that imported non-entry library paths] → Keep and verify the supported package entry exports; inventory repository imports before moving files and note any unavoidable direct-import compatibility concern.
- [Typed exceptions intentionally alter caught error types] → Treat this as an explicit major-version change, document migration from `PlatformException`, preserve native code/message/details, and test mappings for method and event channel failures.
- [The existing tests use loose mocks and incomplete teardown] → Refactor incrementally with focused contract tests and run the full `flutter test` suite, followed by `dart format .` and `flutter analyze`.
- [Several existing platform errors use inconsistent, free-form native codes] → Preserve those raw codes in the typed exception's `code` field and use a generic platform-failure subtype unless a stable documented code is already available; do not invent or normalize cross-platform contract codes here.

## Migration Plan

1. Move implementation to `lib/src/` while preserving declarations and package entry exports.
2. Update internal imports and tests to the new paths; add focused tests alongside each moved responsibility.
3. Complete documentation, verify contract and public API tests, and run the mandated format, analysis, and test commands.
4. Roll back by reverting the Dart moves and associated test changes if public exports or channel behavior regress; no native migration is required.
