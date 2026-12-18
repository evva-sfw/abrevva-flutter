//import 'dart:html';

import 'dart:async';
import 'dart:ffi';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

import 'abrevva_exceptions.dart';
import 'abrevva_param_classes.dart';
import 'abrevva_platform_interface.dart';

/// Converts framework stream failures into plugin-owned exceptions.
/// The transform preserves non-platform stream errors and their stack traces.
StreamTransformer<T, T> _mapPlatformStreamErrors<T>(String method) {
  return StreamTransformer<T, T>.fromHandlers(
    handleError: (Object error, StackTrace stackTrace, EventSink<T> sink) {
      if (error is PlatformException) {
        sink.addError(
          AbrevvaPlatformException(
            method: method,
            code: error.code,
            message: error.message ?? 'The platform operation failed.',
            details: error.details,
            cause: error,
            stackTrace: stackTrace,
          ),
          stackTrace,
        );
        return;
      }
      if (error is MissingPluginException) {
        sink.addError(
          AbrevvaPlatformException(
            method: method,
            code: 'missing_plugin',
            message:
                error.message ?? 'No platform implementation is registered.',
            cause: error,
            stackTrace: stackTrace,
          ),
          stackTrace,
        );
        return;
      }
      sink.addError(error, stackTrace);
    },
  );
}

/// Maps method-channel framework failures to the plugin exception hierarchy.
extension _MethodChannelErrorMapping on MethodChannel {
  Future<T?> _invokeMethod<T>(String method, [Object? arguments]) async {
    try {
      return await invokeMethod<T>(method, arguments);
    } on PlatformException catch (error) {
      throw AbrevvaPlatformException(
        method: method,
        code: error.code,
        message: error.message ?? 'The platform operation failed.',
        details: error.details,
        cause: error,
        stackTrace: StackTrace.current,
      );
    } on MissingPluginException catch (error) {
      throw AbrevvaPlatformException(
        method: method,
        code: 'missing_plugin',
        message: error.message ?? 'No platform implementation is registered.',
        cause: error,
        stackTrace: StackTrace.current,
      );
    }
  }
}

/// An implementation of [MethodChannelCodingStation] that uses method channels.
class MethodChannelCodingStation extends AbrevvaCodingStationPlatform {
  /// The method channel used to interact with the native platform.
  var _methodChannel = const MethodChannel('AbrevvaCodingStation');
  set methodChannel(MethodChannel channel) => _methodChannel = channel;

  @override
  Future<void> register(
      String url, String clientId, String username, String password) async {
    Map<String, String> map = {
      'url': url,
      'clientId': clientId,
      'username': username,
      'password': password,
    };
    await _methodChannel._invokeMethod<void>('register', map);
  }

  @override
  Future<void> connect() async {
    await _methodChannel._invokeMethod<void>('connect');
  }

  @override
  Future<void> write() async {
    await _methodChannel._invokeMethod<void>('write');
  }

  @override
  Future<void> disconnect() async {
    await _methodChannel._invokeMethod<void>('disconnect');
  }
}

/// An implementation of [AbrevvaCryptoPlatform] that uses method channels.
class MethodChannelAbrevvaCrypto extends AbrevvaCryptoPlatform {
  /// The method channel used to interact with the native platform.
  var _methodChannel = const MethodChannel('AbrevvaCrypto');
  set methodChannel(MethodChannel channel) => _methodChannel = channel;

  @override
  Future<StringResult> random(int numBytes) async {
    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>>('random', {'numBytes': numBytes});
    if (result == null || result["value"] == null) {
      throw AbrevvaInvalidResponseException(
          method: 'random', message: 'random(): error retrieving StringResult');
    }
    return StringResult(result["value"]);
  }

  @override
  Future<KeyPairResult> generateKeyPair() async {
    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>>('generateKeyPair');
    if (result == null ||
        result["privateKey"] == null ||
        result["publicKey"] == null) {
      throw const AbrevvaInvalidResponseException(
          method: 'generateKeyPair', message: 'Missing key pair fields.');
    }
    return KeyPairResult(result["privateKey"], result["publicKey"]);
  }

  @override
  Future<EncryptResult> encrypt(
      String key, String iv, String adata, String pt, int tagLength) async {
    final result =
        await _methodChannel._invokeMethod<Map<dynamic, dynamic>>('encrypt', {
      'key': key,
      'iv': iv,
      'adata': adata,
      'pt': pt,
      'tagLength': tagLength,
    });
    if (result == null ||
        result["cipherText"] == null ||
        result["authTag"] == null) {
      throw const AbrevvaInvalidResponseException(
          method: 'encrypt', message: 'Missing encryption result fields.');
    }
    return EncryptResult(result["cipherText"], result["authTag"]);
  }

  @override
  Future<DecryptResult> decrypt(
      String key, String iv, String adata, String ct, int tagLength) async {
    final result =
        await _methodChannel._invokeMethod<Map<dynamic, dynamic>?>('decrypt', {
      'key': key,
      'iv': iv,
      'adata': adata,
      'ct': ct,
      'tagLength': tagLength,
    });
    if (result == null ||
        result["plainText"] == null ||
        result["authOk"] == null) {
      throw const AbrevvaInvalidResponseException(
          method: 'decrypt', message: 'Missing decryption result fields.');
    }
    return DecryptResult(result["plainText"], result["authOk"]);
  }

  @override
  Future<bool> encryptFile(
      String sharedSecret, String ptPath, String ctPath) async {
    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>>('encryptFile', {
      'sharedSecret': sharedSecret,
      'ptPath': ptPath,
      'ctPath': ctPath,
    });
    if (result == null || result["opOk"] == null) {
      throw AbrevvaInvalidResponseException(
          method: 'encryptFile',
          message: 'encryptFile(): error retrieving opOk');
    }
    return result["opOk"];
  }

  @override
  Future<StringResult> computeSharedSecret(
      String privateKey, String peerPublicKey) async {
    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>?>('computeSharedSecret', {
      'privateKey': privateKey,
      'peerPublicKey': peerPublicKey,
    });
    if (result == null || result["sharedSecret"] == null) {
      throw const AbrevvaInvalidResponseException(
          method: 'computeSharedSecret', message: 'Missing shared secret.');
    }
    return StringResult(result["sharedSecret"]);
  }

  @override
  Future<bool> decryptFile(
      String sharedSecret, String ctPath, String ptPath) async {
    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>>('decryptFile', {
      'sharedSecret': sharedSecret,
      'ctPath': ctPath,
      'ptPath': ptPath,
    });
    if (result == null || result["opOk"] == null) {
      throw AbrevvaInvalidResponseException(
          method: 'decryptFile',
          message: 'decryptFile(): error retrieving opOk');
    }
    return result["opOk"];
  }

  @override
  Future<bool> decryptFileFromURL(
      String sharedSecret, String url, String ptPath) async {
    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>>('decryptFileFromURL', {
      'sharedSecret': sharedSecret,
      'url': url,
      'ptPath': ptPath,
    });
    if (result == null || result["opOk"] == null) {
      throw AbrevvaInvalidResponseException(
          method: 'decryptFile',
          message: 'decryptFile(): error retrieving opOk');
    }
    return result["opOk"];
  }

  @override
  Future<StringResult> derive(
      String key, String salt, String info, int length) async {
    final result =
        await _methodChannel._invokeMethod<Map<dynamic, dynamic>>('derive', {
      'key': key,
      'salt': salt,
      'info': info,
      'length': length,
    });
    if (result == null || result["value"] == null) {
      throw AbrevvaInvalidResponseException(
          method: 'decryptFile',
          message: 'decryptFile(): error retrieving value');
    }
    return StringResult(result["value"]);
  }

  @override
  Future<ED25519PublicKeyResult> computeED25519PublicKey(
      String privateKey) async {
    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>>('computeED25519PublicKey', {
      'privateKey': privateKey,
    });
    if (result == null || result["publicKey"] == null) {
      throw const AbrevvaInvalidResponseException(
          method: 'computeED25519PublicKey', message: 'Missing public key.');
    }
    return ED25519PublicKeyResult(result["publicKey"]);
  }

  @override
  Future<SignResult> sign(String privateKey, String data) async {
    final result =
        await _methodChannel._invokeMethod<Map<dynamic, dynamic>>('sign', {
      'privateKey': privateKey,
      'data': data,
    });
    if (result == null || result["signature"] == null) {
      throw AbrevvaInvalidResponseException(
          method: 'sign', message: 'sign(): error retrieving signature');
    }
    return SignResult(result["signature"]);
  }

  @override
  Future<void> verify(String publicKey, String data, String signature) async {
    await _methodChannel._invokeMethod<void>('verify', {
      'publicKey': publicKey,
      'data': data,
      'signature': signature,
    });
  }
}

/// An implementation of [AbrevvaBlePlatform] that uses method channels.
class MethodChannelAbrevvaBlePlatform extends AbrevvaBlePlatform {
  /// The method channel used to interact with the native platform.
  var _methodChannel = const MethodChannel('AbrevvaBle');
  set methodChannel(MethodChannel channel) => _methodChannel = channel;

  final _notificationStreams = <String, StreamSubscription<dynamic>>{};
  final _connectStreams = <String, StreamSubscription<dynamic>>{};
  StreamSubscription<dynamic>? _enabledNotificationStream;

  /// Setter are necessary for testing
  var _connectEventChannel = const EventChannel('connectEventChannel');
  set connectEventChannel(EventChannel channel) =>
      _connectEventChannel = channel;

  var _startScanEventChannel = const EventChannel('startScanEventChannel');
  set startScanEventChannel(EventChannel channel) =>
      _startScanEventChannel = channel;

  var _startNotificationsEventChannel =
      const EventChannel('startNotificationsEventChannel');
  set startNotificationsEventChannel(EventChannel channel) =>
      _startNotificationsEventChannel = channel;

  var _startEnabledNotificationsEventChannel =
      const EventChannel('startEnabledNotificationsEventChannel');
  set startEnabledNotificationsEventChannel(EventChannel channel) =>
      _startEnabledNotificationsEventChannel = channel;

  @override
  Future<void> initialize(bool androidNeverForLocation) async {
    if (Platform.isAndroid) {
      List<Permission> permissions = [];
      final eval =
          await _methodChannel._invokeMethod<bool?>('evaluateSdkVersion') ??
              false;
      if (eval) {
        permissions.add(Permission.bluetoothScan);
        permissions.add(Permission.bluetoothConnect);
      } else {
        permissions.add(Permission.bluetooth);
      }

      if (androidNeverForLocation) {
        permissions.add(Permission.location);
      }

      await permissions.request();
      return;
    } else {
      return await _methodChannel._invokeMethod<void>(
          'initialize', {'androidNeverForLocation': androidNeverForLocation});
    }
  }

  @override
  Future<bool> isEnabled() async {
    return await _methodChannel._invokeMethod<bool?>('isEnabled') ?? false;
  }

  @override
  Future<bool> isLocationEnabled() async {
    return await _methodChannel._invokeMethod<bool?>('isLocationEnabled') ??
        false;
  }

  @override
  Future<void> startEnabledNotifications(
      void Function(bool result) callback) async {
    _enabledNotificationStream = _startEnabledNotificationsEventChannel
        .receiveBroadcastStream()
        .transform(_mapPlatformStreamErrors('startEnabledNotifications'))
        .listen((event) {
      if (event == null || event["value"] == null) {
        throw const AbrevvaInvalidResponseException(
            method: 'startEnabledNotifications',
            message: 'Missing enabled notification value.');
      }
      callback(event['value']);
    });
    return await _methodChannel
        ._invokeMethod<void>('startEnabledNotifications');
  }

  @override
  Future<void> stopEnabledNotifications() async {
    await _enabledNotificationStream?.cancel();
    _enabledNotificationStream = null;
    return await _methodChannel._invokeMethod<void>('stopEnabledNotifications');
  }

  @override
  Future<void> openLocationSettings() async {
    return await _methodChannel._invokeMethod<void>('openLocationSettings');
  }

  @override
  Future<void> openBluetoothSettings() async {
    return await _methodChannel._invokeMethod<void>('openBluetoothSettings');
  }

  @override
  Future<void> openAppSettings() async {
    return await _methodChannel._invokeMethod<void>('openAppSettings');
  }

  BatteryStatus _getBatteryStatusHelper(String? status) {
    if (status == null) {
      return BatteryStatus.unknown;
    } else if (status == 'battery-full') {
      return BatteryStatus.batteryFull;
    } else {
      return BatteryStatus.batteryEmpty;
    }
  }

  ComponentType _getComponentType(String? type) {
    return type == null
        ? ComponentType.unknown
        : ComponentType.values.byName(type);
  }

  BleDevice _mapScanResult(Map<Object?, Object?> data) {
    Map<Object?, Object?> advertisementData =
        data["advertisementData"] as Map<Object?, Object?>;
    Map<Object?, Object?> mfData =
        advertisementData["manufacturerData"] as Map<Object?, Object?>;
    final mf = BleDeviceManufacturerData(
      companyIdentifier: mfData["companyIdentifier"] as int?,
      version: mfData["version"] as int?,
      componentType: _getComponentType(mfData["componentType"] as String?),
      mainFirmwareVersionMajor: mfData["mainFirmwareVersionMajor"] as int?,
      mainFirmwareVersionMinor: mfData["mainFirmwareVersionMinor"] as int?,
      mainFirmwareVersionPatch: mfData["mainFirmwareVersionPatch"] as int?,
      componentHAL: mfData["componentHAL"] as int?,
      batteryStatus:
          _getBatteryStatusHelper(mfData["batteryStatus"] as String?),
      mainConstructionMode: mfData["mainConstructionMode"] as bool?,
      subConstructionMode: mfData["subConstructionMode"] as bool?,
      isOnline: mfData["isOnline"] as bool?,
      officeModeEnabled: mfData["officeModeEnabled"] as bool?,
      twoFactorRequired: mfData["twoFactorRequired"] as bool?,
      officeModeActive: mfData["officeModeActive"] as bool?,
      identifier: mfData["identifier"] as String?,
      subFirmwareVersionMajor: mfData["subFirmwareVersionMajor"] as int?,
      subFirmwareVersionMinor: mfData["subFirmwareVersionMinor"] as int?,
      subFirmwareVersionPatch: mfData["subFirmwareVersionPatch"] as int?,
      subComponentIdentifier: mfData["subComponentIdentifier"] as String?,
    );
    return BleDevice(
        deviceId: data["deviceId"] as String,
        name: data["name"] as String?,
        advertisementData: BleDeviceAdvertisementData(
            rssi: advertisementData["rssi"] as int?,
            isConnectable: advertisementData["isConnectable"] as bool?,
            manufacturerData: mf));
  }

  @override
  Future<void> startScan({
    required void Function(BleDevice result) onScanResult,
    void Function(bool success)? onScanStart,
    void Function(bool success)? onScanStop,
    String? macFilter,
    bool? allowDuplicates,
    int? timeout,
  }) async {
    StreamSubscription<dynamic>? broadcastStream;

    broadcastStream = _startScanEventChannel
        .receiveBroadcastStream()
        .transform(_mapPlatformStreamErrors('startScan'))
        .listen((result) {
      switch (result["event"]) {
        case "onScanResult":
          onScanResult(_mapScanResult(result["value"]));
          break;
        case "onScanStart":
          onScanStart?.call(result["value"] as bool);
          break;
        case "onScanStop":
          final subscription = broadcastStream;
          if (subscription != null) {
            unawaited(subscription.cancel());
          }
          onScanStop?.call(result["value"] as bool);
          break;
        default:
          return;
      }
    });

    return await _methodChannel._invokeMethod<void>('startScan', {
      'macFilter': macFilter,
      'allowDuplicates': allowDuplicates,
      'timeout': timeout
    });
  }

  @override
  Future<String?> stopScan() async {
    return _methodChannel._invokeMethod<String?>('stopScan');
  }

  @override
  Future<bool> connect(
    String deviceId,
    int timeout,
    void Function(String address)? onDisconnect,
  ) async {
    if (onDisconnect != null) {
      _connectStreams[deviceId] = _connectEventChannel
          .receiveBroadcastStream()
          .transform(_mapPlatformStreamErrors('connect'))
          .listen((result) {
        if (result["value"] == null) {
          throw AbrevvaInvalidResponseException(
              method: 'connect', message: 'connect(): error retrieving value');
        }
        final addr = result["value"] as String;
        final subscription = _connectStreams.remove(addr);
        if (subscription != null) {
          unawaited(subscription.cancel());
        }
        onDisconnect.call(addr);
      });
    }

    final result = await _methodChannel._invokeMethod<bool?>('connect', {
      'deviceId': deviceId,
      'timeout': timeout,
    });
    if (result == null) {
      throw AbrevvaInvalidResponseException(
          method: 'connect', message: 'connect(): error retrieving value');
    }
    return result;
  }

  @override
  Future<void> disconnect(String deviceId) async {
    await _methodChannel._invokeMethod<bool?>('disconnect', {
      'deviceId': deviceId,
    });
  }

  @override
  Future<List<Uint8>> read(String deviceId, String service,
      String characteristic, int timeout) async {
    final result =
        await _methodChannel._invokeMethod<Map<dynamic, dynamic>?>('read', {
      'deviceId': deviceId,
      'service': service,
      'characteristic': characteristic,
      'timeout': timeout,
    });
    if (result == null || result["value"] == null) {
      throw AbrevvaInvalidResponseException(
          method: 'read', message: 'read(): error retrieving value');
    }
    return result["value"] as List<Uint8>;
  }

  @override
  Future<void> write(String deviceId, String service, String characteristic,
      String value, int timeout) async {
    return await _methodChannel._invokeMethod<void>('write', {
      'deviceId': deviceId,
      'service': service,
      'characteristic': characteristic,
      'value': value,
      'timeout': timeout,
    });
  }

  String _toCamelCase(String input) {
    List<String> words = input.toLowerCase().split('_');
    for (int i = 1; i < words.length; i++) {
      words[i] = words[i].substring(0, 1).toUpperCase() + words[i].substring(1);
    }
    return words.join('');
  }

  @Deprecated("Use disengageWithXvnResponse() instead.")
  @override
  Future<DisengageStatusType> disengage(
      String deviceId,
      String mobileId,
      String mobileDeviceKey,
      String mobileGroupId,
      String mobileAccessData,
      bool isPermanentRelease) async {
    final result = await _methodChannel._invokeMethod<String?>('disengage', {
      'deviceId': deviceId,
      'mobileId': mobileId,
      'mobileDeviceKey': mobileDeviceKey,
      'mobileGroupId': mobileGroupId,
      'mobileAccessData': mobileAccessData,
      'isPermanentRelease': isPermanentRelease,
    });
    if (result == null) {
      throw AbrevvaInvalidResponseException(
          method: 'disengage', message: 'disengage(): error retrieving value');
    }
    return DisengageStatusType.values.byName(_toCamelCase(result));
  }

  @override
  Future<DisengageResult> disengageWithXvnResponse(
      String deviceId,
      String mobileId,
      String mobileDeviceKey,
      String mobileGroupId,
      String mobileAccessData,
      bool isPermanentRelease) async {
    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>?>('disengageWithXvnResponse', {
      'deviceId': deviceId,
      'mobileId': mobileId,
      'mobileDeviceKey': mobileDeviceKey,
      'mobileGroupId': mobileGroupId,
      'mobileAccessData': mobileAccessData,
      'isPermanentRelease': isPermanentRelease,
    });
    if (result == null) {
      throw AbrevvaInvalidResponseException(
          method: 'disengage', message: 'disengage(): error retrieving value');
    }
    return DisengageResult(
      status: DisengageStatusType.values
          .byName(_toCamelCase(result["status"] as String)),
      xvnData: result["xvnData"] as String?,
    );
  }

  @override
  Future<bool> startNotifications(
      String deviceId,
      String service,
      String characteristic,
      int timeout,
      void Function(String result) callback) async {
    final key =
        "notification|$deviceId|${service.toLowerCase()}|${characteristic.toLowerCase()}";
    _notificationStreams[key] = _startNotificationsEventChannel
        .receiveBroadcastStream()
        .transform(_mapPlatformStreamErrors('startNotifications'))
        .listen((event) {
      if (event == null || event["status"] == "error") {
        final subscription = _notificationStreams.remove(key);
        if (subscription != null) {
          unawaited(subscription.cancel());
        }
        return;
      }
      if (event[key] != null) {
        callback(event[key]["value"]);
      }
    });

    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>?>('startNotifications', {
      'deviceId': deviceId,
      'service': service,
      'characteristic': characteristic,
      'timeout': timeout,
    });
    if (result == null || result["value"] == null) {
      throw const AbrevvaInvalidResponseException(
          method: 'startNotifications',
          message: 'Missing notification result.');
    }
    return result["value"];
  }

  @override
  Future<bool> stopNotifications(String deviceId, String service,
      String characteristic, int timeout) async {
    final key =
        "notification|$deviceId|${service.toLowerCase()}|${characteristic.toLowerCase()}";
    final subscription = _notificationStreams.remove(key);
    await subscription?.cancel();

    final result = await _methodChannel
        ._invokeMethod<Map<dynamic, dynamic>?>('stopNotifications', {
      'deviceId': deviceId,
      'service': service,
      'characteristic': characteristic,
      'timeout': timeout,
    });
    if (result == null || result["value"] == null) {
      throw const AbrevvaInvalidResponseException(
          method: 'stopNotifications', message: 'Missing notification result.');
    }
    return result["value"];
  }

  @override
  Future<bool> signalize(String deviceId) async {
    final result = await _methodChannel
        ._invokeMethod<bool?>('signalize', {'deviceId': deviceId});
    if (result == null) {
      throw const AbrevvaInvalidResponseException(
          method: 'signalize', message: 'Missing signalize result.');
    }
    return result;
  }
}
