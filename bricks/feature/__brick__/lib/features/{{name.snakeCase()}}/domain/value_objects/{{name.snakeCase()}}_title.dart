import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '{{name.snakeCase()}}_title.freezed.dart';

/// Always-valid {{name.sentenceCase()}} title: trimmed, 1–[maxLength] characters.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class {{name.pascalCase()}}Title with _${{name.pascalCase()}}Title {
  const {{name.pascalCase()}}Title._();

  const factory {{name.pascalCase()}}Title._internal(String value) = _{{name.pascalCase()}}Title;

  /// Longest allowed title.
  static const int maxLength = 100;

  /// Trims and validates [input].
  static Either<ValueFailure<String>, {{name.pascalCase()}}Title> create(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      return left(ValueFailure.invalidFormat(failedValue: input));
    }
    if (trimmed.length > maxLength) {
      return left(
        ValueFailure.aboveMaximum(failedValue: input, max: '$maxLength'),
      );
    }
    return right({{name.pascalCase()}}Title._internal(trimmed));
  }
}
