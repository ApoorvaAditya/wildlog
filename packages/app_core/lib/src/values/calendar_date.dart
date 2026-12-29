import 'package:app_core/src/errors/value_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'calendar_date.freezed.dart';

/// A day on the calendar, without a time or a time zone: a birthday, a due
/// date, the last day of an offer.
///
/// A `DateTime` for such a day is a moment, so it can become the day before
/// in another time zone, and two of them on the same day may differ. Store
/// [iso], and get today from a `Clock`: `CalendarDate.of(clock.now())`.
///
/// `copyWith` is disabled: it would let callers add a time.
@Freezed(copyWith: false)
abstract class CalendarDate
    with _$CalendarDate
    implements Comparable<CalendarDate> {
  const new _();

  const factory _internal(DateTime utcMidnight) = _CalendarDate;

  static final RegExp _pattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  /// Reads `2001-02-03`. Rejects days that do not exist, such as
  /// `2001-02-30`.
  static Either<ValueFailure<String>, CalendarDate> parse(String input) {
    final parts = _pattern.firstMatch(input)?.groups([1, 2, 3]);
    if (parts case [final String y, final String m, final String d]) {
      final date = CalendarDate._internal(
        DateTime.utc(int.parse(y), int.parse(m), int.parse(d)),
      );
      if (date.iso == input) return right(date);
    }
    return left(ValueFailure.invalidFormat(failedValue: input));
  }

  /// The day shown by [moment] on its own clock.
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it skips validation; this one cannot produce an invalid date)
  static CalendarDate of(DateTime moment) => CalendarDate._internal(
    DateTime.utc(moment.year, moment.month, moment.day),
  );

  /// `2001-02-03`, to store and to send. Not for people: format [local] with
  /// a date format of the app's language.
  String get iso => [
    '${utcMidnight.year}'.padLeft(4, '0'),
    '${utcMidnight.month}'.padLeft(2, '0'),
    '${utcMidnight.day}'.padLeft(2, '0'),
  ].join('-');

  /// This day as a local [DateTime] at midnight, for formatting and pickers.
  DateTime get local =>
      DateTime(utcMidnight.year, utcMidnight.month, utcMidnight.day);

  /// The day [days] later (earlier when negative).
  CalendarDate addDays(int days) => CalendarDate._internal(
    DateTime.utc(utcMidnight.year, utcMidnight.month, utcMidnight.day + days),
  );

  /// The same day [months] later (earlier when negative). A month after 31
  /// January is the last day of February.
  CalendarDate addMonths(int months) {
    final month = utcMidnight.month + months;
    final lastDay = DateTime.utc(utcMidnight.year, month + 1, 0).day;
    final day = utcMidnight.day > lastDay ? lastDay : utcMidnight.day;
    return CalendarDate._internal(DateTime.utc(utcMidnight.year, month, day));
  }

  /// How many days from this day to [other]; negative when [other] is
  /// earlier.
  int daysUntil(CalendarDate other) =>
      other.utcMidnight.difference(utcMidnight).inDays;

  /// Whether this day comes before [other].
  bool isBefore(CalendarDate other) => compareTo(other) < 0;

  /// Whether this day comes after [other].
  bool isAfter(CalendarDate other) => compareTo(other) > 0;

  @override
  int compareTo(CalendarDate other) => utcMidnight.compareTo(other.utcMidnight);
}
