import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'place_name.freezed.dart';

/// Where the user stayed: a campground, lodge, town or anything else.
///
/// Always valid: trimmed, 1 to [maxLength] characters.
@Freezed(copyWith: false)
abstract class PlaceName with _$PlaceName {
  const new _();

  const factory _internal(String value) = _PlaceName;

  /// Longest text accepted.
  static const int maxLength = 200;

  /// Validates [input], trimming surrounding whitespace. A failure carries
  /// the trimmed length.
  static Either<ValueFailure<int>, PlaceName> create(String input) {
    final trimmed = input.trim();
    return switch (trimmed.length) {
      0 => left(const ValueFailure.belowMinimum(failedValue: 0, min: 1)),
      final length when length > maxLength => left(
        ValueFailure.aboveMaximum(failedValue: length, max: maxLength),
      ),
      _ => right(PlaceName._internal(trimmed)),
    };
  }
}
