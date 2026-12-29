import 'dart:math';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:test/test.dart';

void main() {
  group('SystemClock', () {
    test('reads the system time', () {
      final before = DateTime.now();
      final now = const SystemClock().now();
      expect(now.isBefore(before), isFalse);
      expect(now.difference(before).inSeconds.abs(), lessThan(5));
    });
  });

  group('FakeClock', () {
    test('shows the time it is given, and moves only when told', () {
      final clock = FakeClock(DateTime.utc(2030, 5, 5));
      expect(clock.now(), DateTime.utc(2030, 5, 5));
      clock.advance(const Duration(days: 2));
      expect(clock.now(), DateTime.utc(2030, 5, 7));
      clock.time = DateTime.utc(2000);
      expect(clock.now(), DateTime.utc(2000));
    });

    test('starts at 2025-01-01 UTC by default', () {
      expect(FakeClock().now(), DateTime.utc(2025));
    });
  });

  group('RandomSource', () {
    test('SecureRandomSource stays in range, and tolerates a bad max', () {
      final source = SecureRandomSource();
      for (var i = 0; i < 200; i++) {
        expect(source.nextInt(10), inInclusiveRange(0, 9));
        expect(source.nextDouble(), inInclusiveRange(0, 1));
      }
      expect(source.nextInt(0), 0);
      expect(source.nextInt(-5), 0);
    });

    test('SecureRandomSource can wrap a seeded generator', () {
      final a = SecureRandomSource(Random(1));
      final b = SecureRandomSource(Random(1));
      expect(
        [a.nextInt(1000), a.nextInt(1000)],
        [b.nextInt(1000), b.nextInt(1000)],
      );
    });

    test('FixedRandomSource cycles through its values', () {
      final source = FixedRandomSource([0.1, 0.9]);
      expect(source.nextDouble(), 0.1);
      expect(source.nextInt(10), 9);
      expect(source.nextDouble(), 0.1);
      expect(FixedRandomSource().nextDouble(), 0.5);
      expect(FixedRandomSource(const []).nextInt(0), 0);
    });
  });
}
