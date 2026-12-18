import 'dart:async';

import 'package:abrevva/abrevva.dart';
import 'package:abrevva/src/abrevva_method_channel.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class Func<T, U> {
  final T Function(U) f;

  Func(this.f);

  T invoke(U args) => f(args);
}

class MockFunction<T, U> extends Mock implements Func<T, U> {}

class MockEventChannel extends Mock implements EventChannel {}

class MockFuture<T> extends Mock implements Future<T> {}

class MockStream<T> extends Mock implements Stream<T> {}

class MockStreamSubscription<T> extends Mock implements StreamSubscription<T> {}

class FakeStreamTransformer extends Fake
    implements StreamTransformer<dynamic, dynamic> {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => registerFallbackValue(FakeStreamTransformer()));
  group('AbrevvaCrypto Tests', () {
    MethodChannelAbrevvaCrypto platform = MethodChannelAbrevvaCrypto();
    const MethodChannel channel = MethodChannel('AbrevvaCrypto');

    setUp(() {
      platform = MethodChannelAbrevvaCrypto();
      platform.methodChannel = channel;
    });
    test('random', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'random');
            expect(methodCall.arguments, {'numBytes': 5});
            handlerCalled = true;
            return {'value': 'abcde'};
          });

      await platform.random(5);

      expect(handlerCalled, true);
    });
    test('generateKeyPair', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'generateKeyPair');
            expect(methodCall.arguments, isNull);
            handlerCalled = true;
            return {'privateKey': 'privateKey', 'publicKey': 'publicKey'};
          });

      await platform.generateKeyPair();

      expect(handlerCalled, true);
    });
    test('encrypt', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'encrypt');
            expect(methodCall.arguments, {
              'key': 'key',
              'iv': 'iv',
              'adata': 'adata',
              'pt': 'pt',
              'tagLength': 0,
            });
            handlerCalled = true;
            return {'cipherText': 'cipherText', 'authTag': 'authTag'};
          });

      await platform.encrypt('key', 'iv', 'adata', 'pt', 0);

      expect(handlerCalled, true);
    });
    test('decrypt', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'decrypt');
            expect(methodCall.arguments, {
              'key': 'key',
              'iv': 'iv',
              'adata': 'adata',
              'ct': 'ct',
              'tagLength': 0,
            });
            handlerCalled = true;
            return {'plainText': 'plainText', 'authOk': 'authOk'};
          });

      await platform.decrypt('key', 'iv', 'adata', 'ct', 0);

      expect(handlerCalled, true);
    });
    test('encryptFile', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'encryptFile');
            expect(methodCall.arguments, {
              'sharedSecret': 'sharedSecret',
              'ptPath': 'ptPath',
              'ctPath': 'ctPath',
            });
            handlerCalled = true;
            return {'opOk': true};
          });

      await platform.encryptFile('sharedSecret', 'ptPath', 'ctPath');

      expect(handlerCalled, true);
    });
    test('computeSharedSecret', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'computeSharedSecret');
            expect(methodCall.arguments, {
              'privateKey': 'privateKey',
              'peerPublicKey': 'publicKey',
            });
            handlerCalled = true;
            return {'sharedSecret': 'sharedSecret'};
          });

      await platform.computeSharedSecret('privateKey', 'publicKey');

      expect(handlerCalled, true);
    });
    test('decryptFile', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'decryptFile');
            expect(methodCall.arguments, {
              'sharedSecret': 'sharedSecret',
              'ctPath': 'ctPath',
              'ptPath': 'ptPath',
            });
            handlerCalled = true;
            return {'opOk': true};
          });

      await platform.decryptFile('sharedSecret', 'ctPath', 'ptPath');

      expect(handlerCalled, true);
    });
    test('decryptFileFromURL', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'decryptFileFromURL');
            expect(methodCall.arguments, {
              'sharedSecret': 'sharedSecret',
              'url': 'url',
              'ptPath': 'ptPath',
            });
            handlerCalled = true;
            return {'opOk': true};
          });

      await platform.decryptFileFromURL('sharedSecret', 'url', 'ptPath');

      expect(handlerCalled, true);
    });
    test('decryptFile', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'decryptFile');
            expect(methodCall.arguments, {
              'sharedSecret': 'sharedSecret',
              'ctPath': 'ctPath',
              'ptPath': 'ptPath',
            });
            handlerCalled = true;
            return {'opOk': true};
          });

      await platform.decryptFile('sharedSecret', 'ctPath', 'ptPath');

      expect(handlerCalled, true);
    });
    test('derive', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'derive');
            expect(methodCall.arguments, {
              'key': 'key',
              'salt': 'salt',
              'info': 'info',
              'length': 0,
            });
            handlerCalled = true;
            return {'value': 'value'};
          });

      await platform.derive('key', 'salt', 'info', 0);

      expect(handlerCalled, true);
    });
    test('computeED25519PublicKey', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'computeED25519PublicKey');
            expect(methodCall.arguments, {'privateKey': 'privateKey'});
            handlerCalled = true;
            return {'publicKey': 'publicKey'};
          });

      await platform.computeED25519PublicKey('privateKey');

      expect(handlerCalled, true);
    });
    test('sign', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'sign');
            expect(methodCall.arguments, {
              'privateKey': 'privateKey',
              'data': 'data',
            });
            handlerCalled = true;
            return {'signature': 'signature'};
          });

      await platform.sign('privateKey', 'data');

      expect(handlerCalled, true);
    });
    test('verify', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            expect(methodCall.method, 'verify');
            expect(methodCall.arguments, {
              'publicKey': 'publicKey',
              'data': 'data',
              'signature': 'signature',
            });
            handlerCalled = true;
            return {
              'publicKey': 'publicKey',
              'data': 'data',
              'signature': 'signature',
            };
          });

      await platform.verify('publicKey', 'data', 'signature');

      expect(handlerCalled, true);
    });
  });
  group('AbrevvaBle Tests', () {
    MethodChannelAbrevvaBlePlatform platform =
        MethodChannelAbrevvaBlePlatform();
    const MethodChannel channel = MethodChannel('AbrevvaBle');
    late var mockEventChannel = MockEventChannel();
    late var mockStream = MockStream<dynamic>();
    late var mockStreamSubscription = MockStreamSubscription();
    late MockFunction<void, bool> testCallback;
    dynamic capturedFunction;

    void simulateNativeMethodCall(String functionName, dynamic output) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            return methodCall.method == functionName ? output : null;
          });
    }

    setUp(() {
      platform = MethodChannelAbrevvaBlePlatform();
      platform.methodChannel = channel;
      registerFallbackValue(BleDevice(deviceId: "deviceId"));
      platform.startEnabledNotificationsEventChannel = mockEventChannel;
      platform.connectEventChannel = mockEventChannel;
      platform.startNotificationsEventChannel = mockEventChannel;
      platform.startScanEventChannel = mockEventChannel;
      when(
        () => mockEventChannel.receiveBroadcastStream(any()),
      ).thenAnswer((_) => mockStream);
      mockStreamSubscription = MockStreamSubscription();
      when(
        () => mockStream.transform<dynamic>(
          any<StreamTransformer<dynamic, dynamic>>(),
        ),
      ).thenAnswer((_) => mockStream);
      when(
        () => mockStream.listen(captureAny()),
      ).thenReturn(mockStreamSubscription);
      testCallback = MockFunction<void, bool>();
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
      capturedFunction = null;
    });

    group("startEnabledNotifications", () {
      test('should not call callback on error', () async {
        simulateNativeMethodCall('startEnabledNotifications', null);

        try {
          platform.startEnabledNotifications(testCallback.invoke);
          fail("startEnabledNotifications(): should have thrown");
          // ignore: empty_catches
        } catch (e) {}
        verifyNever(() => testCallback.invoke(any()));
      });

      test('should call callback if no error occurred', () async {
        simulateNativeMethodCall('startEnabledNotifications', {'value': true});

        await platform.startEnabledNotifications(testCallback.invoke);
        capturedFunction = verify(
          () => mockStream.listen(captureAny()),
        ).captured.last;
        capturedFunction({'value': true});

        verify(() => testCallback.invoke(any())).called(1);
      });
    });
    group('startNotifications', () {
      test('callback should not be called on error', () {
        final testCallback = MockFunction<void, String>();
        simulateNativeMethodCall('startNotifications', {'value': true});

        platform.startNotifications(
          'deviceId',
          'service',
          'char',
          1000,
          testCallback.invoke,
        );
        final capturedFunction = verify(
          () => mockStream.listen(captureAny()),
        ).captured.single;
        when(
          () => mockStreamSubscription.cancel(),
        ).thenAnswer((_) => MockFuture());
        capturedFunction({'status': 'error'});

        verifyNever(() => testCallback.invoke(any()));
      });
    });
    group("startScan", () {
      test('callback should not be called on error', () async {
        simulateNativeMethodCall('startScan', {});
        final onScanResultCallback = MockFunction<void, BleDevice>();
        await platform.startScan(onScanResult: onScanResultCallback.invoke);
        final capturedFunction = verify(
          () => mockStream.listen(captureAny()),
        ).captured.single;

        capturedFunction({'status': 'error'});

        verifyNever(() => onScanResultCallback.invoke(any()));
      });

      test(
        'callback should be called and ScanResult should contain correct data',
        () {
          simulateNativeMethodCall('startScan', {});
          BleDevice callbackResults = BleDevice(deviceId: "id");
          final event = {
            'event': 'onScanResult',
            'value': {
              'deviceId': 'deviceId',
              'name': 'name',
              'advertisementData': {
                'manufacturerData': {
                  'companyIdentifier': 123,
                  'isOnline': true,
                  'identifier': 'identifierString',
                },
              },
            },
          };
          testCallback(BleDevice result) => callbackResults = result;
          platform.startScan(onScanResult: testCallback);
          final capturedFunction = verify(
            () => mockStream.listen(captureAny()),
          ).captured.last;

          capturedFunction(event);

          expect(callbackResults.deviceId, 'deviceId');
          expect(callbackResults.name, 'name');
          expect(
            callbackResults.advertisementData?.manufacturerData?.isOnline,
            true,
          );
          expect(
            callbackResults
                .advertisementData
                ?.manufacturerData
                ?.companyIdentifier,
            123,
          );
          expect(
            callbackResults.advertisementData?.manufacturerData?.identifier,
            'identifierString',
          );
        },
      );
    });
    test('isEnabled', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            if (methodCall.method == 'isEnabled') {
              handlerCalled = true;
            }
            return null;
          });

      await platform.isEnabled();

      expect(handlerCalled, true);
    });
    test('isLocationEnabled', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            if (methodCall.method == 'isLocationEnabled') {
              handlerCalled = true;
            }
            return null;
          });

      await platform.isLocationEnabled();

      expect(handlerCalled, true);
    });
    test('stopEnabledNotifications', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            if (methodCall.method == 'stopEnabledNotifications') {
              handlerCalled = true;
            }
            return null;
          });
      when(
        () => mockStreamSubscription.cancel(),
      ).thenAnswer((_) => MockFuture());

      await platform.stopEnabledNotifications();

      expect(handlerCalled, true);
    });
    test('openLocationSettings', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            if (methodCall.method == 'openLocationSettings') {
              handlerCalled = true;
            }
            return null;
          });

      await platform.openLocationSettings();

      expect(handlerCalled, true);
    });
    test('openBluetoothSettings', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            if (methodCall.method == 'openBluetoothSettings') {
              handlerCalled = true;
            }
            return null;
          });

      await platform.openBluetoothSettings();

      expect(handlerCalled, true);
    });
    test('openAppSettings', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            if (methodCall.method == 'openAppSettings') {
              handlerCalled = true;
            }
            return null;
          });

      await platform.openAppSettings();

      expect(handlerCalled, true);
    });
    test('stopScan', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            if (methodCall.method == 'stopScan') {
              handlerCalled = true;
            }
            return null;
          });

      await platform.stopScan();

      expect(handlerCalled, true);
    });
    test('initialize', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            if (methodCall.method == 'initialize') {
              handlerCalled = true;
            }
            return null;
          });

      await platform.initialize(false);

      expect(handlerCalled, true);
    });
    test('disconnect', () async {
      simulateNativeMethodCall('disconnect', true);
      var success = true;
      try {
        await platform.disconnect('deviceId');
      } catch (err) {
        success = false;
      }
      expect(success, true);
    });
    test('write', () async {
      bool handlerCalled = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
            if (methodCall.method == 'write') {
              handlerCalled = true;
            }
            return null;
          });

      await platform.write('deviceId', 'service', 'characteristic', 'value', 0);

      expect(handlerCalled, true);
    });

    test('stopNotifications', () async {
      simulateNativeMethodCall('stopNotifications', {'value': true});
      when(
        () => mockStreamSubscription.cancel(),
      ).thenAnswer((_) => MockFuture());
      var success = true;
      try {
        await platform.stopNotifications(
          'deviceId',
          'service',
          'characteristic',
          0,
        );
      } catch (err) {
        success = false;
      }
      expect(success, true);
    });
  });

  group('AbrevvaPlatformException mapping', () {
    const channel = MethodChannel('AbrevvaCrypto');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    late MethodChannelAbrevvaCrypto platform;

    setUp(() {
      platform = MethodChannelAbrevvaCrypto()..methodChannel = channel;
    });

    tearDown(() => messenger.setMockMethodCallHandler(channel, null));

    test(
      'retains code, message, details, and method for native failures',
      () async {
        messenger.setMockMethodCallHandler(channel, (_) async {
          throw PlatformException(
            code: 'native_failure',
            message: 'operation failed',
            details: {'reason': 'test'},
          );
        });

        await expectLater(
          platform.verify('key', 'data', 'signature'),
          throwsA(
            isA<AbrevvaPlatformException>()
                .having((error) => error.method, 'method', 'verify')
                .having((error) => error.code, 'code', 'native_failure')
                .having((error) => error.message, 'message', 'operation failed')
                .having((error) => error.details, 'details', {
                  'reason': 'test',
                }),
          ),
        );
      },
    );

    test(
      'reports malformed successful payloads as a typed response error',
      () async {
        messenger.setMockMethodCallHandler(channel, (_) async => null);

        await expectLater(
          platform.random(4),
          throwsA(isA<AbrevvaInvalidResponseException>()),
        );
      },
    );
  });
}
