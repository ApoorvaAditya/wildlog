import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'counter_id.freezed.dart';

/// Always-valid counter identifier: 1–64 chars of `a-z`, `0-9`, `_`, `-`,
/// starting with a letter or digit.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class CounterId with _$CounterId {
  const new _();

  const factory _internal(String value) = _CounterId;

  /// The app's single counter.
  static const CounterId primary = CounterId._internal('counter');

  static final RegExp _pattern = RegExp(r'^[a-z0-9][a-z0-9_-]{0,63}$');

  /// Validates [input].
  static Either<ValueFailure<String>, CounterId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(CounterId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}
