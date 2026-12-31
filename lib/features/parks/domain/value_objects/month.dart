import 'package:fpdart/fpdart.dart';

/// A month of the year, for a park's best months to visit.
enum Month {
  /// January.
  january,

  /// February.
  february,

  /// March.
  march,

  /// April.
  april,

  /// May.
  may,

  /// June.
  june,

  /// July.
  july,

  /// August.
  august,

  /// September.
  september,

  /// October.
  october,

  /// November.
  november,

  /// December.
  december;

  /// 1 for January through 12 for December.
  int get number => index + 1;

  /// The month numbered [input] (1 to 12), or `None`.
  static Option<Month> fromNumber(int input) =>
      input >= 1 && input <= 12 ? Some(values[input - 1]) : const None();
}
