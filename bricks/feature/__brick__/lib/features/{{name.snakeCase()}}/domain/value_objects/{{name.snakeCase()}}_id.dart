import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '{{name.snakeCase()}}_id.freezed.dart';

/// Always-valid {{name.sentenceCase()}} identifier: 1–64 chars of `a-z`, `0-9`, `_`, `-`.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class {{name.pascalCase()}}Id with _${{name.pascalCase()}}Id {
  const {{name.pascalCase()}}Id._();

  const factory {{name.pascalCase()}}Id._internal(String value) = _{{name.pascalCase()}}Id;

  /// The feature's default record.
  static const {{name.pascalCase()}}Id primary = {{name.pascalCase()}}Id._internal('primary');

  static final RegExp _pattern = RegExp(r'^[a-z0-9][a-z0-9_-]{0,63}$');

  /// Validates [input].
  static Either<ValueFailure<String>, {{name.pascalCase()}}Id> create(String input) =>
      _pattern.hasMatch(input)
      ? right({{name.pascalCase()}}Id._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}
