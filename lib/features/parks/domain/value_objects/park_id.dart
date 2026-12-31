import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'park_id.freezed.dart';

/// Always-valid park identifier from the park data file: a lowercase slug
/// such as `grand-teton` (1 to 64 characters of `a-z`, `0-9` and `-`,
/// starting and ending with a letter or digit).
@Freezed(copyWith: false)
abstract class ParkId with _$ParkId {
  const new _();

  const factory _internal(String value) = _ParkId;

  static final RegExp _pattern = RegExp(
    r'^[a-z0-9](?:[a-z0-9-]{0,62}[a-z0-9])?$',
  );

  /// Validates [input].
  static Either<ValueFailure<String>, ParkId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(ParkId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}
