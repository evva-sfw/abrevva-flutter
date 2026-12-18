import 'dart:ffi';

import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'abrevva_method_channel.dart';
import 'abrevva_param_classes.dart';

/// Defines coding-station operations implemented by a platform plugin.
/// Applications use the public facade rather than calling this boundary directly.
abstract class AbrevvaCodingStationPlatform extends PlatformInterface {
  /// Creates a platform interface protected by the plugin registration token.
  AbrevvaCodingStationPlatform() : super(token: _token);

  static final Object _token = Object();

  static AbrevvaCodingStationPlatform _instance = MethodChannelCodingStation();

  /// The default instance of [AbrevvaCodingStationPlatform] to use.
  ///
  /// Defaults to [AbrevvaCodingStationPlatform].
  static AbrevvaCodingStationPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [AbrevvaCodingStationPlatform] when
  /// they register themselves.
  static set instance(AbrevvaCodingStationPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Performs the platform operation described by this method.
  Future<void> register(
      String url, String clientId, String username, String password) {
    throw UnimplementedError('register() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> connect() {
    throw UnimplementedError('connect() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> write() {
    throw UnimplementedError('write() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> disconnect() {
    throw UnimplementedError('disconnect() has not been implemented.');
  }
}

/// Defines cryptographic operations implemented by a platform plugin.
/// Platform adapters decode native responses into the typed result models.
abstract class AbrevvaCryptoPlatform extends PlatformInterface {
  /// Creates a platform interface protected by the plugin registration token.
  AbrevvaCryptoPlatform() : super(token: _token);

  static final Object _token = Object();

  static AbrevvaCryptoPlatform _instance = MethodChannelAbrevvaCrypto();

  /// The default instance of [AbrevvaCryptoPlatform] to use.
  ///
  /// Defaults to [MethodChannelAbrevvaCrypto].
  static AbrevvaCryptoPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [AbrevvaCryptoPlatform] when
  /// they register themselves.
  static set instance(AbrevvaCryptoPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Performs the platform operation described by this method.
  Future<StringResult> random(int numBytes) {
    throw UnimplementedError('random() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<KeyPairResult> generateKeyPair() {
    throw UnimplementedError('random() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<EncryptResult> encrypt(
      String key, String iv, String adata, String pt, int tagLength) {
    throw UnimplementedError('encrypt() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<DecryptResult> decrypt(
      String key, String iv, String adata, String ct, int tagLength) {
    throw UnimplementedError('decrypt() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<bool> encryptFile(String sharedSecret, String ptPath, String ctPath) {
    throw UnimplementedError('encryptFile() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<StringResult> computeSharedSecret(
      String privateKey, String peerPublicKey) {
    throw UnimplementedError('computeSharedSecret() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<bool> decryptFile(String sharedSecret, String ctPath, String ptPath) {
    throw UnimplementedError('decryptFile() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<bool> decryptFileFromURL(
      String sharedSecret, String url, String ptPath) {
    throw UnimplementedError('decryptFileFromURL() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<StringResult> derive(
      String key, String salt, String info, int length) {
    throw UnimplementedError('derive() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<ED25519PublicKeyResult> computeED25519PublicKey(String privateKey) {
    throw UnimplementedError(
        'computeED25519PublicKey() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<SignResult> sign(String privateKey, String data) {
    throw UnimplementedError('sign() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> verify(String publicKey, String data, String signature) {
    throw UnimplementedError('sign() has not been implemented.');
  }
}

/// Defines Bluetooth Low Energy operations implemented by a platform plugin.
/// Platform adapters own channel communication and native payload decoding.
abstract class AbrevvaBlePlatform extends PlatformInterface {
  /// Creates a Bluetooth platform interface protected by its registration token.
  AbrevvaBlePlatform() : super(token: _token);

  static final Object _token = Object();

  static AbrevvaBlePlatform _instance = MethodChannelAbrevvaBlePlatform();

  /// The default instance of [AbrevvaBlePlatform] to use.
  ///
  /// Defaults to [MethodChannelAbrevvaBlePlatform].
  static AbrevvaBlePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [AbrevvaBlePlatform] when
  /// they register themselves.
  static set instance(AbrevvaBlePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Performs the platform operation described by this method.
  Future<void> initialize(bool androidNeverForLocation) {
    throw UnimplementedError('initialize() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<bool> isEnabled() {
    throw UnimplementedError('isEnabled() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<bool> isLocationEnabled() {
    throw UnimplementedError('isLocationEnabled() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> startEnabledNotifications(void Function(bool result) callback) {
    throw UnimplementedError(
        'startEnabledNotifications() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> stopEnabledNotifications() {
    throw UnimplementedError(
        'stopEnabledNotifications() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<Map<dynamic, dynamic>?> runInitialization() {
    throw UnimplementedError('runInitialization() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> openLocationSettings() {
    throw UnimplementedError(
        'openLocationSettings() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> openBluetoothSettings() {
    throw UnimplementedError(
        'openBluetoothSettings() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> openAppSettings() {
    throw UnimplementedError('openAppSettings() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> startScan({
    required void Function(BleDevice result) onScanResult,
    void Function(bool success)? onScanStart,
    void Function(bool success)? onScanStop,
    String? macFilter,
    bool? allowDuplicates,
    int? timeout,
  }) {
    throw UnimplementedError('startScan() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<String?> stopScan() {
    throw UnimplementedError('stopScan() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<bool> connect(String deviceId, int timeout,
      void Function(String address)? onDisconnect) {
    throw UnimplementedError('connect() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> disconnect(String deviceId) {
    throw UnimplementedError('disconnect() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<List<Uint8>> read(
      String deviceId, String service, String characteristic, int timeout) {
    throw UnimplementedError('read() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> write(String deviceId, String service, String characteristic,
      String value, int timeout) {
    throw UnimplementedError('write() has not been implemented.');
  }

  @Deprecated("Use disengageWithXvnResponse() instead.")

  /// Performs the platform operation described by this method.
  Future<DisengageStatusType> disengage(
      String deviceId,
      String mobileId,
      String mobileDeviceKey,
      String mobileGroupId,
      String mobileAccessData,
      bool isPermanentRelease) {
    throw UnimplementedError('disengage() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<DisengageResult> disengageWithXvnResponse(
      String deviceId,
      String mobileId,
      String mobileDeviceKey,
      String mobileGroupId,
      String mobileAccessData,
      bool isPermanentRelease) {
    throw UnimplementedError(
        'disengageWithXvnResponse() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<void> startNotifications(
      String deviceId,
      String service,
      String characteristic,
      int timeout,
      void Function(String result) callback) {
    throw UnimplementedError('startNotifications() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<bool> stopNotifications(
      String deviceId, String service, String characteristic, int timeout) {
    throw UnimplementedError('startNotifications() has not been implemented.');
  }

  /// Performs the platform operation described by this method.
  Future<bool> signalize(String deviceId) {
    throw UnimplementedError('deviceId() has not been implemented.');
  }
}
