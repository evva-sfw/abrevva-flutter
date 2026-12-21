# ios-plugin-distribution Specification

## Purpose

Defines how Flutter iOS applications consume the Abrevva plugin and its native SDK through Swift Package Manager while preserving the plugin's Flutter-facing behavior.

## Requirements

### Requirement: iOS plugin resolves through Flutter Swift Package Manager
The plugin MUST be discoverable and buildable by Flutter's iOS Swift Package Manager integration as a native iOS package, without requiring this plugin to be installed as a CocoaPod.

#### Scenario: SPM-enabled iOS host app
- **WHEN** a compatible Flutter iOS application enables Swift Package Manager and depends on `abrevva`
- **THEN** Flutter resolves, builds, links, and registers the iOS plugin through Swift Package Manager without an `abrevva` Pod target

### Requirement: Supported iOS SDK is delivered via SPM
The iOS plugin MUST resolve a supported `AbrevvaSDK` version starting at 4.0.0 through Swift Package Manager and MUST retain the SDK modules needed by its native functionality.

#### Scenario: Fresh iOS dependency resolution
- **WHEN** the iOS package dependencies are resolved from a clean checkout
- **THEN** the package selects a compatible `AbrevvaSDK` 4.x release and builds the BLE, cryptography, and coding-station integration without a CocoaPods `AbrevvaSDK` dependency

### Requirement: Existing Flutter channels remain compatible
The migration MUST preserve existing Flutter-facing iOS channel names, method and event names, argument and result shapes, and documented error behavior unless an SDK 4.0.0 incompatibility is explicitly documented as a breaking change.

#### Scenario: Plugin call after registration
- **WHEN** an iOS application invokes an existing BLE, cryptography, or coding-station method or listens to an existing event channel after plugin registration
- **THEN** the plugin accepts the existing Flutter contract and returns the same shape of result or event as before the packaging migration

### Requirement: iOS installation requirements are explicit
The published plugin MUST state that its iOS integration requires Flutter Swift Package Manager support and MUST give CocoaPods-only consumers actionable migration instructions.

#### Scenario: CocoaPods-only host upgrades
- **WHEN** an iOS application that relies solely on CocoaPods upgrades to the SPM-only plugin release
- **THEN** the installation guidance directs its maintainer to enable Flutter Swift Package Manager integration and remove any explicit `abrevva` Pod dependency, rather than implying `pod install` can install this plugin

#### Scenario: Host also uses CocoaPods-only plugins
- **WHEN** an SPM-enabled host uses other plugins that still require CocoaPods
- **THEN** the guidance distinguishes this plugin's SPM-only requirement from the host's separate CocoaPods requirements

### Requirement: Example exercises the supported iOS installation
The repository's iOS example MUST build and run its native plugin tests using the SPM integration without requiring the example's own CocoaPods installation.

#### Scenario: Clean example build and test
- **WHEN** a maintainer prepares the example with the documented Flutter and Xcode versions and builds or runs its iOS tests from a clean checkout
- **THEN** the example resolves its iOS dependencies through SPM and its plugin remains registered after startup
