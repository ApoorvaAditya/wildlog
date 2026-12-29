import 'package:app_core/app_core.dart';
import 'package:test/test.dart';

AppVersion version(String text) =>
    AppVersion.create(text).getOrElse((f) => fail('$f'));

void main() {
  group('AppVersion', () {
    test('parses major.minor.patch only', () {
      expect(version(' 1.20.3 ').toString(), '1.20.3');
      for (final bad in [
        '',
        '1',
        '1.2',
        '1.2.3.4',
        '1.2.x',
        '-1.0.0',
        '1.2.3+4',
      ]) {
        expect(AppVersion.create(bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('orders by major, then minor, then patch', () {
      expect(version('2.0.0').isBelow(version('10.0.0')), isTrue);
      expect(version('1.2.0').isBelow(version('1.10.0')), isTrue);
      expect(version('1.2.3').isBelow(version('1.2.4')), isTrue);
      expect(version('1.2.3').isBelow(version('1.2.3')), isFalse);
      expect(version('2.0.0').compareTo(version('1.9.9')), greaterThan(0));
      expect(version('1.2.3'), version('1.2.3'));
    });
  });
}
