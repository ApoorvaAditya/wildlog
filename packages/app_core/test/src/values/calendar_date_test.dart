import 'package:app_core/app_core.dart';
import 'package:test/test.dart';

void main() {
  CalendarDate dateOf(String iso) =>
      CalendarDate.parse(iso).getOrElse((f) => fail('$f'));

  test('reads and writes ISO dates', () {
    for (final iso in ['2001-02-03', '2004-02-29', '0999-12-31']) {
      expect(dateOf(iso).iso, iso);
    }
  });

  test('rejects days that do not exist and other text', () {
    for (final input in [
      '2001-02-30',
      '2001-02-29',
      '2001-13-01',
      '2001-2-3',
      '2001-02-03T00:00:00',
      '',
      'x',
    ]) {
      expect(CalendarDate.parse(input).isLeft(), isTrue, reason: input);
    }
  });

  test('takes the day a clock shows, whatever its time zone', () {
    expect(CalendarDate.of(DateTime(2001, 2, 3, 23, 59)).iso, '2001-02-03');
    expect(CalendarDate.of(DateTime.utc(2001, 2, 3)).iso, '2001-02-03');
    expect(dateOf('2001-02-03').local, DateTime(2001, 2, 3));
  });

  test('two moments of one day are the same date', () {
    expect(
      CalendarDate.of(DateTime(2001, 2, 3, 8)),
      CalendarDate.of(DateTime.utc(2001, 2, 3, 20)),
    );
  });

  test('adds months, keeping to the end of short ones', () {
    final date = dateOf('2003-01-31');
    for (final (months, iso) in [
      (0, '2003-01-31'),
      (1, '2003-02-28'),
      (13, '2004-02-29'),
      (12, '2004-01-31'),
      (-1, '2002-12-31'),
      (-2, '2002-11-30'),
    ]) {
      expect(date.addMonths(months).iso, iso, reason: '$months');
    }
  });

  test('orders and counts days', () {
    final a = dateOf('2001-02-28');
    final b = dateOf('2001-03-01');
    expect(a.isBefore(b), isTrue);
    expect(b.isAfter(a), isTrue);
    expect(a.isAfter(a), isFalse);
    expect(a.daysUntil(b), 1);
    expect(b.daysUntil(a), -1);
    expect([b, a]..sort(), [a, b]);
  });

  test('adding days and counting them agree', () {
    final start = dateOf('2000-12-27');
    for (var days = -4000; days <= 4000; days += 37) {
      expect(start.daysUntil(start.addDays(days)), days);
    }
  });
}
