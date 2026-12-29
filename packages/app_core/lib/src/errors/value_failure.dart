import 'package:freezed_annotation/freezed_annotation.dart';

part 'value_failure.freezed.dart';

/// Why a raw input could not become a value object.
///
/// Value objects never throw. Their `create` factories return
/// `Either<ValueFailure<T>, ValueObject>`, so invalid input is a typed outcome
/// the caller must handle instead of an exception that can crash the app.
@freezed
sealed class ValueFailure<T> with _$ValueFailure<T> {
  /// [failedValue] is smaller than the allowed [min].
  const factory belowMinimum({required T failedValue, required T min}) =
      BelowMinimum<T>;

  /// [failedValue] is larger than the allowed [max].
  const factory aboveMaximum({required T failedValue, required T max}) =
      AboveMaximum<T>;

  /// [failedValue] does not have the required shape (pattern, length, ...).
  const factory invalidFormat({required T failedValue}) = InvalidFormat<T>;
}
