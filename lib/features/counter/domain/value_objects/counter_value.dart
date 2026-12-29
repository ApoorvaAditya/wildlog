import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'counter_value.freezed.dart';

/// Always-valid counter value in the range [min]..[max].
///
/// The constructor is private, so the only ways to get an instance are
/// [CounterValue.create] (validated) and [CounterValue.zero] (a known-valid
/// constant). An invalid `CounterValue` can never exist.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class CounterValue with _$CounterValue {
  const new _();

  const factory _internal(int value) = _CounterValue;

  /// Smallest allowed value.
  static const int min = 0;

  /// Largest allowed value (kept within the safe integer range on web).
  static const int max = 999999999;

  /// The counter's starting value.
  static const CounterValue zero = CounterValue._internal(min);

  /// Validates [input] and returns either a [ValueFailure] or a valid value.
  static Either<ValueFailure<int>, CounterValue> create(int input) =>
      switch (input) {
        < min => left(ValueFailure.belowMinimum(failedValue: input, min: min)),
        > max => left(ValueFailure.aboveMaximum(failedValue: input, max: max)),
        _ => right(CounterValue._internal(input)),
      };

  /// Whether [increment] would succeed.
  bool get canIncrement => value < max;

  /// Whether [decrement] would succeed.
  bool get canDecrement => value > min;

  /// The next value, or a [ValueFailure] when already at [max].
  Either<ValueFailure<int>, CounterValue> increment() => create(value + 1);

  /// The previous value, or a [ValueFailure] when already at [min].
  Either<ValueFailure<int>, CounterValue> decrement() => create(value - 1);
}
