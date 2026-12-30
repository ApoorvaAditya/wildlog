import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_name.freezed.dart';

/// What the user did, in their own words: a hike, a ranger talk, stargazing.
///
/// Always valid: trimmed, 1 to [maxLength] characters.
@Freezed(copyWith: false)
abstract class ActivityName with _$ActivityName {
  const new _();

  const factory _internal(String value) = _ActivityName;

  /// Longest text accepted.
  static const int maxLength = 100;

  /// Validates [input], trimming surrounding whitespace. A failure carries
  /// the trimmed length.
  static Either<ValueFailure<int>, ActivityName> create(String input) {
    final trimmed = input.trim();
    return switch (trimmed.length) {
      0 => left(const ValueFailure.belowMinimum(failedValue: 0, min: 1)),
      final length when length > maxLength => left(
        ValueFailure.aboveMaximum(failedValue: length, max: maxLength),
      ),
      _ => right(ActivityName._internal(trimmed)),
    };
  }
}
