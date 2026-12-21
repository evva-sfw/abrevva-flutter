# Proposal

## Why

The Android library's `testDebugUnitTest` task fails before executing tests because Gradle cannot load the JUnit Platform launcher. The test runtime needs the platform launcher alongside the existing JUnit Jupiter dependencies so the task can start and run the current unit tests.

## What Changes

- Add the JUnit Platform launcher to the Android library's unit-test runtime, aligned with the existing JUnit Jupiter version.
- Verify the Android unit-test task starts and executes successfully.

## Capabilities

This is a test-build configuration fix and does not change product behavior or any existing capability requirements. Specs are intentionally skipped (`skip_specs: true`).

## Impact

- `android/build.gradle`: unit-test runtime dependency configuration.
- Validation: `./gradlew :abrevva:testDebugUnitTest` from `example/android/`.
