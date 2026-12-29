import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_user_id.freezed.dart';

/// An opaque user identifier for analytics: 1 to 64 characters, no `@` and no
/// whitespace, so an email address or a name cannot be used by accident.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AnalyticsUserId with _$AnalyticsUserId {
  const new _();

  const factory _internal(String value) = _AnalyticsUserId;

  static final RegExp _pattern = RegExp(r'^[^@\s]{1,64}$');

  /// Validates [input].
  static Either<ValueFailure<String>, AnalyticsUserId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(AnalyticsUserId._internal(input))
      // The rejected value is not echoed: it may be personal data.
      : left(const ValueFailure.invalidFormat(failedValue: '<redacted>'));

  @override
  String toString() => 'AnalyticsUserId(<redacted>)';
}
