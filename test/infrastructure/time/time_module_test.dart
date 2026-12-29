import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:template/infrastructure/time/time_module.dart';

class _Module extends TimeModule;

void main() {
  test('provides the real clock, secure randomness and random ids', () {
    final module = _Module();
    expect(module.clock(), isA<SystemClock>());
    final random = module.randomSource();
    expect(random, isA<SecureRandomSource>());
    final ids = module.idGenerator(random);
    expect(ids.next(), isNot(ids.next()));
  });
}
