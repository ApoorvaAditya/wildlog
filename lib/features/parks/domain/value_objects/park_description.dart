import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'park_description.freezed.dart';

/// Always-valid words about a park, in English as the park data has them:
/// trimmed, 1 to [maxLength] characters.
@Freezed(copyWith: false)
abstract class ParkDescription with _$ParkDescription {
  const new _();

  const factory _internal(String value) = _ParkDescription;

  /// Longest description accepted.
  static const int maxLength = 2000;

  /// Validates [input], trimming surrounding whitespace. A failure carries
  /// the trimmed length.
  static Either<ValueFailure<int>, ParkDescription> create(String input) {
    final trimmed = input.trim();
    return switch (trimmed.length) {
      0 => left(const ValueFailure.belowMinimum(failedValue: 0, min: 1)),
      final length when length > maxLength => left(
        ValueFailure.aboveMaximum(failedValue: length, max: maxLength),
      ),
      _ => right(ParkDescription._internal(trimmed)),
    };
  }
}
