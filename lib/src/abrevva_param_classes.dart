/// Identifies the physical EVVA component advertised by a BLE device.
enum ComponentType {
  handle,
  escutcheon,
  cylinder,
  wallreader,
  emzy,
  iobox,
  unknown,
}

/// Describes the battery state reported by an EVVA component.
enum BatteryStatus { batteryFull, batteryEmpty, unknown }

/// Describes the outcome of a BLE disengage operation.
enum DisengageStatusType {
  /// Component
  authorized,
  authorizedPermanentDisengage,
  authorizedPermanentEngage,
  authorizedBatteryLow,
  authorizedOffline,
  unauthorized,
  unauthorizedOffline,
  signalLocalization,
  mediumDefectOnline,
  mediumBlacklisted,
  error,

  /// Interface
  unableToConnect,
  unableToSetNotifications,
  unableToReadChallenge,
  unableToWriteMDF,
  accessCipherError,
  bleAdapterDisabled,
  unknownDevice,
  unknownStatusCode,
  timeout,
}

/// Contains the status and optional XVN data returned by a disengage operation.
class DisengageResult {
  /// Creates a disengage result with its [status] and optional [xvnData].
  DisengageResult({required this.status, this.xvnData});

  /// Indicates the outcome of the disengage operation.
  DisengageStatusType status;

  /// Contains optional XVN response data returned by the component.
  String? xvnData;
}

/// Holds manufacturer-specific data decoded from a BLE advertisement.
class BleDeviceManufacturerData {
  /// Creates manufacturer data with the supplied optional [companyIdentifier]
  /// and component metadata.
  BleDeviceManufacturerData({
    this.companyIdentifier,
    this.version,
    this.componentType,
    this.mainFirmwareVersionMajor,
    this.mainFirmwareVersionMinor,
    this.mainFirmwareVersionPatch,
    this.componentHAL,
    this.batteryStatus,
    this.mainConstructionMode,
    this.subComponentIdentifier,
    this.isOnline,
    this.officeModeEnabled,
    this.twoFactorRequired,
    this.officeModeActive,
    this.identifier,
    this.subFirmwareVersionMajor,
    this.subFirmwareVersionMinor,
    this.subFirmwareVersionPatch,
    this.subConstructionMode,
  });

  int? companyIdentifier;
  int? version;
  ComponentType? componentType;
  int? mainFirmwareVersionMajor;
  int? mainFirmwareVersionMinor;
  int? mainFirmwareVersionPatch;
  int? componentHAL;
  BatteryStatus? batteryStatus;
  bool? mainConstructionMode;
  bool? subConstructionMode;
  bool? isOnline;
  bool? officeModeEnabled;
  bool? twoFactorRequired;
  bool? officeModeActive;
  String? identifier;
  int? subFirmwareVersionMajor;
  int? subFirmwareVersionMinor;
  int? subFirmwareVersionPatch;
  String? subComponentIdentifier;
}

/// Holds signal-strength, raw, and manufacturer data from a BLE advertisement.
class BleDeviceAdvertisementData {
  /// Creates advertisement data with the supplied optional [rssi] and metadata.
  BleDeviceAdvertisementData({
    this.isConnectable,
    this.manufacturerData,
    this.rssi,
  });

  int? rssi;
  bool? isConnectable;
  BleDeviceManufacturerData? manufacturerData;
}

/// Describes a discovered Bluetooth Low Energy device.
class BleDevice {
  /// Creates a device identified by [deviceId] with optional advertisement data.
  BleDevice({required this.deviceId, this.name, this.advertisementData});

  String deviceId;
  String? name;
  BleDeviceAdvertisementData? advertisementData;
}

/// Holds a string returned by a cryptographic platform operation.
class StringResult {
  /// Creates a result containing [value].
  StringResult(this.value);

  String value;
}

/// Holds a generated private and public cryptographic key pair.
class KeyPairResult {
  /// Creates a key pair with [privateKey] and [publicKey].
  KeyPairResult(this.privateKey, this.publicKey);

  String privateKey;
  String publicKey;
}

/// Holds the ciphertext and authentication tag from encryption.
class EncryptResult {
  /// Creates an encryption result with [cipherText] and [authTag].
  EncryptResult(this.cipherText, this.authTag);

  String cipherText;
  String authTag;
}

/// Holds the plaintext and authentication result from decryption.
class DecryptResult {
  /// Creates a decryption result with [plainText] and [authOk].
  DecryptResult(this.plainText, this.authOk);

  String plainText;
  String authOk;
}

/// Holds a derived ED25519 public key.
class ED25519PublicKeyResult {
  /// Creates a result containing [publicKey].
  ED25519PublicKeyResult(this.publicKey);

  String publicKey;
}

/// Holds a cryptographic signature.
class SignResult {
  /// Creates a result containing [signature].
  SignResult(this.signature);

  String signature;
}

/// Associates a platform cryptographic error with its native error-code value.
enum AbrevvaCryptoError {
  encryptCryptoError('EncryptCryptoError'),
  encryptEmptyResultError('EncryptEmptyResultError'),
  encryptInvalidArgumentError('EncryptInvalidArgumentError'),
  encryptFileCryptoError('EncryptFileCryptoError'),
  encryptFileInvalidArgumentError('EncryptFileInvalidArgumentError'),
  decryptInvalidArgumentError('DecryptInvalidArgumentError'),
  decryptEmptyResultError('DecryptEmptyResultError'),
  decryptCryptoError('DecryptCryptoError'),
  decryptFileCryptoError('DecryptFileCryptoError'),
  decryptFileInvalidArgumentError('DecryptFileInvalidArgumentError'),
  decryptFileFromURLNetworkError('DecryptFileFromURLNetworkError'),
  decryptFileFromURLNotFoundError('DecryptFileFromURLNotFoundError'),
  decryptFileFromURLInaccessibleError('DecryptFileFromURLInaccessibleError'),
  decryptFileFromURLNoResponseDataError(
    'DecryptFileFromURLNoResponseDataError',
  ),
  decryptFileFromURLInvalidArgumentError(
    'DecryptFileFromURLInvalidArgumentError',
  ),
  decryptFileFromURLCryptoError('DecryptFileFromURLCryptoError'),
  generateKeypairError('GenerateKeypairError'),
  computeSharedSecretError('ComputeSharedSecretError'),
  computeSharedSecretInvalidArgumentError(
    'ComputeSharedSecretInvalidArgumentError',
  ),
  computeED25519PublicKeyError('ComputeED25519PublicKeyError'),
  computeED25519PublicKeyInvalidArgumentError(
    'ComputeED25519PublicKeyInvalidArgumentError',
  ),
  signCryptoError('SignCryptoError'),
  signInvalidArgumentError('SignInvalidArgumentError'),
  verifyCryptoError('VerifyCryptoError'),
  verifyFailedError('VerifyFailedError'),
  verifyInvalidArgumentError('VerifyInvalidArgumentError'),
  randomError('RandomError'),
  deriveInvalidArgumentError('DeriveInvalidArgumentError'),
  deriveEmptyResultError('DeriveEmptyResultError'),
  deriveCryptoError('DeriveCryptoError'),
  unkownError('UnkownError');

  const AbrevvaCryptoError(this.value);

  /// The native error-code value for this error.
  final String value;

  /// Returns the enum matching [code], or the fallback for unrecognized codes.
  static AbrevvaCryptoError fromString(String code) {
    return AbrevvaCryptoError.values.firstWhere(
      (error) => error.value == code,
      orElse: () => AbrevvaCryptoError.encryptCryptoError,
    );
  }
}
