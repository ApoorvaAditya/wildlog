import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'nps_code.freezed.dart';

/// Always-valid National Park Service park code: four lowercase letters,
/// such as `yose`. It names the park in the Park Service's data (photos and
/// descriptions). Sequoia and Kings Canyon share one.
@Freezed(copyWith: false)
abstract class NpsCode with _$NpsCode {
  const new _();

  const factory _internal(String value) = _NpsCode;

  static final RegExp _pattern = RegExp(r'^[a-z]{4}$');

  /// Validates [input].
  static Either<ValueFailure<String>, NpsCode> create(String input) =>
      _pattern.hasMatch(input)
      ? right(NpsCode._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}
