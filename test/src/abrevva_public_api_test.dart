import 'package:abrevva/abrevva.dart';
import 'package:abrevva/src/abrevva_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakeCryptoPlatform
    with MockPlatformInterfaceMixin
    implements AbrevvaCryptoPlatform {
  int? randomByteCount;

  @override
  Future<StringResult> random(int numBytes) async {
    randomByteCount = numBytes;
    return StringResult('random-value');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late AbrevvaCryptoPlatform originalPlatform;
  late _FakeCryptoPlatform fakePlatform;

  setUp(() {
    originalPlatform = AbrevvaCryptoPlatform.instance;
    fakePlatform = _FakeCryptoPlatform();
    AbrevvaCryptoPlatform.instance = fakePlatform;
  });

  tearDown(() {
    AbrevvaCryptoPlatform.instance = originalPlatform;
  });

  group('AbrevvaCrypto.random', () {
    test('forwards the byte count and returns the platform result', () async {
      final result = await AbrevvaCrypto.random(12);

      expect(fakePlatform.randomByteCount, 12);
      expect(result.value, 'random-value');
    });
  });
}
