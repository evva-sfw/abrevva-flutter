# Design

## Context

The Android library configures local unit tests with `useJUnitPlatform()` and declares JUnit Jupiter 5.10.0, but does not directly declare the JUnit Platform launcher in the test runtime. Gradle's test executor therefore cannot initialize the platform. The test sources use Jupiter annotations and parameterized tests.

## Goals / Non-Goals

**Goals:**
- Ensure the JUnit Platform launcher is available at runtime for Android library unit tests.
- Keep the launcher version aligned with the existing Jupiter 5.10.0 dependency.

**Non-Goals:**
- Change the test framework, test implementation, or test behavior.
- Modify Android production dependencies or the example app's configuration.

## Decisions

- Add `org.junit.platform:junit-platform-launcher:1.10.0` to the Android library's test runtime dependencies. This supplies Gradle's missing platform launcher while keeping it version-compatible with JUnit Jupiter 5.10.0. Prefer an explicit matching version rather than introducing a new dependency-management mechanism for this focused correction.
- Preserve `useJUnitPlatform()` and the existing Jupiter dependencies because the test suite already uses Jupiter APIs, including parameterized tests.

## Risks / Trade-offs

- [A mismatched launcher version could cause runtime compatibility issues] → Pin the launcher to the corresponding JUnit Platform 1.10.0 release for Jupiter 5.10.0.
- [Dependency resolution may still be affected by repository/network issues] → Validate by running the project's prescribed Gradle unit-test task in the example Android build.

## Migration Plan

No migration is required. Add the test-runtime dependency; rollback by removing it if the configured task still cannot initialize or test execution regresses.
