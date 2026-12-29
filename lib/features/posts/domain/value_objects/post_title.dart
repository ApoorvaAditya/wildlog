import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_title.freezed.dart';

/// Always-valid post title: trimmed, 1 to [maxLength] characters.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class PostTitle with _$PostTitle {
  const new _();

  const factory _internal(String value) = _PostTitle;

  /// Longest allowed title.
  static const int maxLength = 200;

  /// Trims and validates [input].
  static Either<ValueFailure<String>, PostTitle> create(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      return left(ValueFailure.invalidFormat(failedValue: input));
    }
    if (trimmed.length > maxLength) {
      return left(
        ValueFailure.aboveMaximum(failedValue: input, max: '$maxLength'),
      );
    }
    return right(PostTitle._internal(trimmed));
  }
}
