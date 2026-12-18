import 'dart:ffi';

import 'abrevva_param_classes.dart';
import 'abrevva_platform_interface.dart';

/// Provides coding-station registration and lifecycle operations.
/// Delegates each operation to the currently registered platform implementation.
class AbrevvaCodingStation {
  /// Registers coding-station credentials with the native platform.
  ///
  /// [url] is an input to the platform operation. [clientId] is an input to the platform operation. [username] is an input to the platform operation. [password] is an input to the platform operation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> register(
      String url, String clientId, String username, String password) {
    return AbrevvaCodingStationPlatform.instance
        .register(url, clientId, username, password);
  }

  /// Connects to the Bluetooth device identified by [deviceId].
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> connect() {
    return AbrevvaCodingStationPlatform.instance.connect();
  }

  /// Writes [value] to the identified Bluetooth characteristic.
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> write() {
    return AbrevvaCodingStationPlatform.instance.write();
  }

  /// Disconnects from the Bluetooth device identified by [deviceId].
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> disconnect() {
    return AbrevvaCodingStationPlatform.instance.disconnect();
  }
}

/// Provides cryptographic operations through the registered platform implementation.
/// Results are returned as typed values defined by the public package API.
class AbrevvaCrypto {
  /// Generates a random value containing [numBytes] bytes.
  ///
  /// [numBytes] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<StringResult> random(int numBytes) {
    return AbrevvaCryptoPlatform.instance.random(numBytes);
  }

  /// Generates a cryptographic public and private key pair.
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<KeyPairResult> generateKeyPair() {
    return AbrevvaCryptoPlatform.instance.generateKeyPair();
  }

  /// Encrypts [pt] using the provided key and associated data.
  ///
  /// [key] is an input to the platform operation. [iv] is an input to the platform operation. [adata] is an input to the platform operation. [pt] is an input to the platform operation. [tagLength] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<EncryptResult> encrypt(
      String key, String iv, String adata, String pt, int tagLength) {
    return AbrevvaCryptoPlatform.instance
        .encrypt(key, iv, adata, pt, tagLength);
  }

  /// Decrypts [ct] using the provided key and associated data.
  ///
  /// [key] is an input to the platform operation. [iv] is an input to the platform operation. [adata] is an input to the platform operation. [ct] is an input to the platform operation. [tagLength] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<DecryptResult> decrypt(
      String key, String iv, String adata, String ct, int tagLength) {
    return AbrevvaCryptoPlatform.instance
        .decrypt(key, iv, adata, ct, tagLength);
  }

  /// Computes a shared secret from the supplied keys.
  ///
  /// [privateKey] is an input to the platform operation. [peerPublicKey] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<StringResult> computeSharedSecret(
      String privateKey, String peerPublicKey) {
    return AbrevvaCryptoPlatform.instance
        .computeSharedSecret(privateKey, peerPublicKey);
  }

  /// Encrypts the file at [ptPath] into [ctPath].
  ///
  /// [sharedSecret] is an input to the platform operation. [ptPath] is an input to the platform operation. [ctPath] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<bool> encryptFile(
      String sharedSecret, String ptPath, String ctPath) {
    return AbrevvaCryptoPlatform.instance
        .encryptFile(sharedSecret, ptPath, ctPath);
  }

  /// Decrypts the file at [ctPath] into [ptPath].
  ///
  /// [sharedSecret] is an input to the platform operation. [ctPath] is an input to the platform operation. [ptPath] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<bool> decryptFile(
      String sharedSecret, String ctPath, String ptPath) {
    return AbrevvaCryptoPlatform.instance
        .decryptFile(sharedSecret, ctPath, ptPath);
  }

  /// Downloads and decrypts the content at [url] into [ptPath].
  ///
  /// [sharedSecret] is an input to the platform operation. [url] is an input to the platform operation. [ptPath] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<bool> decryptFileFromURL(
      String sharedSecret, String url, String ptPath) {
    return AbrevvaCryptoPlatform.instance
        .decryptFileFromURL(sharedSecret, url, ptPath);
  }

  /// Derives the ED25519 public key from [privateKey].
  ///
  /// [privateKey] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<ED25519PublicKeyResult> computeED25519PublicKey(
      String privateKey) {
    return AbrevvaCryptoPlatform.instance.computeED25519PublicKey(privateKey);
  }

  /// Signs [data] with [privateKey].
  ///
  /// [privateKey] is an input to the platform operation. [data] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<SignResult> sign(String privateKey, String data) {
    return AbrevvaCryptoPlatform.instance.sign(privateKey, data);
  }

  /// Verifies [signature] for [data] using [publicKey].
  ///
  /// [publicKey] is an input to the platform operation. [data] is an input to the platform operation. [signature] is an input to the platform operation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> verify(String publicKey, String data, String signature) {
    return AbrevvaCryptoPlatform.instance.verify(publicKey, data, signature);
  }

  /// Derives a value from [key], [salt], [info], and [length].
  ///
  /// [key] is an input to the platform operation. [salt] is an input to the platform operation. [info] is an input to the platform operation. [length] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<StringResult> derive(
      String key, String salt, String info, int length) {
    return AbrevvaCryptoPlatform.instance.derive(key, salt, info, length);
  }
}

/// Provides Bluetooth Low Energy operations through the platform implementation.
/// Scan and notification callbacks are delivered by the native event channels.
class AbrevvaBle {
  /// Initializes Bluetooth Low Energy support for this platform.
  ///
  /// [androidNeverForLocation] is an input to the platform operation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> initialize(bool androidNeverForLocation) {
    return AbrevvaBlePlatform.instance.initialize(androidNeverForLocation);
  }

  /// Checks whether the Bluetooth adapter is enabled.
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<bool> isEnabled() {
    return AbrevvaBlePlatform.instance.isEnabled();
  }

  /// Checks whether location services are enabled.
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<bool> isLocationEnabled() {
    return AbrevvaBlePlatform.instance.isLocationEnabled();
  }

  /// Starts notifications for Bluetooth enabled-state changes.
  ///
  /// [callback] is an input to the platform operation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> startEnabledNotifications(
      void Function(bool result) callback) {
    return AbrevvaBlePlatform.instance.startEnabledNotifications(callback);
  }

  /// Stops Bluetooth enabled-state notifications.
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> stopEnabledNotifications() {
    return AbrevvaBlePlatform.instance.stopEnabledNotifications();
  }

  /// Opens the platform location settings.
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> openLocationSettings() {
    return AbrevvaBlePlatform.instance.openLocationSettings();
  }

  /// Opens the platform Bluetooth settings.
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> openBluetoothSettings() {
    return AbrevvaBlePlatform.instance.openBluetoothSettings();
  }

  /// Opens this application's platform settings.
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> openAppSettings() {
    return AbrevvaBlePlatform.instance.openAppSettings();
  }

  /// Starts scanning and reports discovered [BleDevice] values.
  ///
  /// [onScanResult] is an input to the platform operation. [onScanStart] is an input to the platform operation. [onScanStop] is an input to the platform operation. [macFilter] is an input to the platform operation. [allowDuplicates] is an input to the platform operation. [timeout] is an input to the platform operation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> startScan({
    required void Function(BleDevice result) onScanResult,
    void Function(bool success)? onScanStart,
    void Function(bool success)? onScanStop,
    String? macFilter,
    bool? allowDuplicates,
    int? timeout,
  }) {
    return AbrevvaBlePlatform.instance.startScan(
        onScanResult: onScanResult,
        onScanStart: onScanStart,
        onScanStop: onScanStop,
        macFilter: macFilter,
        allowDuplicates: allowDuplicates,
        timeout: timeout);
  }

  /// Stops the active Bluetooth scan.
  ///
  /// Delegates the operation to the registered platform implementation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<String?> stopScan() {
    return AbrevvaBlePlatform.instance.stopScan();
  }

  /// Connects to the Bluetooth device identified by [deviceId].
  ///
  /// [deviceId] is an input to the platform operation. [timeout] is an input to the platform operation. [onDisconnect] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<bool> connect(String deviceId, int timeout,
      void Function(String address)? onDisconnect) {
    return AbrevvaBlePlatform.instance.connect(deviceId, timeout, onDisconnect);
  }

  /// Disconnects from the Bluetooth device identified by [deviceId].
  ///
  /// [deviceId] is an input to the platform operation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> disconnect(String deviceId) {
    return AbrevvaBlePlatform.instance.disconnect(deviceId);
  }

  /// Reads a characteristic from the identified Bluetooth service.
  ///
  /// [deviceId] is an input to the platform operation. [service] is an input to the platform operation. [characteristic] is an input to the platform operation. [timeout] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<List<Uint8>> read(
      String deviceId, String service, String characteristic, int timeout) {
    return AbrevvaBlePlatform.instance
        .read(deviceId, service, characteristic, timeout);
  }

  /// Writes [value] to the identified Bluetooth characteristic.
  ///
  /// [deviceId] is an input to the platform operation. [service] is an input to the platform operation. [characteristic] is an input to the platform operation. [value] is an input to the platform operation. [timeout] is an input to the platform operation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> write(String deviceId, String service,
      String characteristic, String value, int timeout) {
    return AbrevvaBlePlatform.instance
        .write(deviceId, service, characteristic, value, timeout);
  }

  @Deprecated("Use disengageWithXvnResponse() instead.")

  /// Sends a disengage request using the supplied mobile access data.
  ///
  /// [deviceId] is an input to the platform operation. [mobileId] is an input to the platform operation. [mobileDeviceKey] is an input to the platform operation. [mobileGroupId] is an input to the platform operation. [mobileAccessData] is an input to the platform operation. [isPermanentRelease] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<DisengageStatusType> disengage(
      String deviceId,
      String mobileId,
      String mobileDeviceKey,
      String mobileGroupId,
      String mobileAccessData,
      bool isPermanentRelease) {
    return AbrevvaBlePlatform.instance.disengage(deviceId, mobileId,
        mobileDeviceKey, mobileGroupId, mobileAccessData, isPermanentRelease);
  }

  /// Sends a disengage request and returns its XVN response.
  ///
  /// [deviceId] is an input to the platform operation. [mobileId] is an input to the platform operation. [mobileDeviceKey] is an input to the platform operation. [mobileGroupId] is an input to the platform operation. [mobileAccessData] is an input to the platform operation. [isPermanentRelease] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<DisengageResult> disengageWithXvnResponse(
      String deviceId,
      String mobileId,
      String mobileDeviceKey,
      String mobileGroupId,
      String mobileAccessData,
      bool isPermanentRelease) {
    return AbrevvaBlePlatform.instance.disengageWithXvnResponse(
        deviceId,
        mobileId,
        mobileDeviceKey,
        mobileGroupId,
        mobileAccessData,
        isPermanentRelease);
  }

  /// Starts notifications for the identified characteristic.
  ///
  /// [deviceId] is an input to the platform operation. [service] is an input to the platform operation. [characteristic] is an input to the platform operation. [timeout] is an input to the platform operation. [callback] is an input to the platform operation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<void> startNotifications(
      String deviceId,
      String service,
      String characteristic,
      int timeout,
      void Function(String result) callback) {
    return AbrevvaBlePlatform.instance.startNotifications(
        deviceId, service, characteristic, timeout, callback);
  }

  /// Stops notifications for the identified characteristic.
  ///
  /// [deviceId] is an input to the platform operation. [service] is an input to the platform operation. [characteristic] is an input to the platform operation. [timeout] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<bool> stopNotifications(
      String deviceId, String service, String characteristic, int timeout) {
    return AbrevvaBlePlatform.instance
        .stopNotifications(deviceId, service, characteristic, timeout);
  }

  /// Requests that the Bluetooth device signal its location.
  ///
  /// [deviceId] is an input to the platform operation.
  ///
  /// Returns the typed value reported by the platform implementation.
  ///
  /// Throws an [AbrevvaException] when the platform operation fails.
  static Future<bool> signalize(String deviceId) {
    return AbrevvaBlePlatform.instance.signalize(deviceId);
  }
}
