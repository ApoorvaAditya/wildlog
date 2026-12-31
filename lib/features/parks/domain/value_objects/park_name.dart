import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'park_name.freezed.dart';

/// Always-valid park name: trimmed, 1 to [maxLength] characters.
@Freezed(copyWith: false)
abstract class ParkName with _$ParkName {
  const new _();

  const factory _internal(String value) = _ParkName;

  /// Longest name accepted.
  static const int maxLength = 80;

  /// Validates [input], trimming surrounding whitespace. A failure carries
  /// the trimmed length.
  static Either<ValueFailure<int>, ParkName> create(String input) {
    final trimmed = input.trim();
    return switch (trimmed.length) {
      0 => left(const ValueFailure.belowMinimum(failedValue: 0, min: 1)),
      final length when length > maxLength => left(
        ValueFailure.aboveMaximum(failedValue: length, max: maxLength),
      ),
      _ => right(ParkName._internal(trimmed)),
    };
  }
}
