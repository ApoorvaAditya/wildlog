import 'package:app_core/src/errors/value_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'access_token.freezed.dart';

/// A non-empty bearer token without whitespace.
///
/// [toString] is redacted so the token never ends up in logs or crash
/// reports by accident; read [value] only where it is sent.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AccessToken with _$AccessToken {
  const new _();

  const factory _internal(String value) = _AccessToken;

  static final RegExp _whitespace = RegExp(r'\s');

  /// Validates [input].
  static Either<ValueFailure<String>, AccessToken> create(String input) =>
      input.isEmpty || _whitespace.hasMatch(input)
      // The failed value is not echoed: it may be a real secret.
      ? left(const ValueFailure.invalidFormat(failedValue: '<redacted>'))
      : right(AccessToken._internal(input));

  @override
  String toString() => 'AccessToken(<redacted>)';
}
