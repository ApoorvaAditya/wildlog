import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'launch_targets.freezed.dart';

/// An email address: one `@`, no whitespace, a dotted domain, at most 254
/// characters. (Deliverability is the mail server's business.)
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class EmailAddress with _$EmailAddress {
  const new _();

  const factory _internal(String value) = _EmailAddress;

  static final RegExp _pattern = RegExp(r'^[^@\s]+@[^@\s.]+(\.[^@\s.]+)+$');

  /// Validates [input] (trimmed).
  static Either<ValueFailure<String>, EmailAddress> create(String input) {
    final trimmed = input.trim();
    return trimmed.length <= 254 && _pattern.hasMatch(trimmed)
        ? right(EmailAddress._internal(trimmed))
        : left(ValueFailure.invalidFormat(failedValue: input));
  }
}

/// A phone number to dial: an optional leading `+` and 3 to 15 digits.
/// Spaces, dashes, dots and brackets are accepted and removed.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class PhoneNumber with _$PhoneNumber {
  const new _();

  const factory _internal(String value) = _PhoneNumber;

  static final RegExp _separators = RegExp(r'[\s\-.()]');
  static final RegExp _pattern = RegExp(r'^\+?[0-9]{3,15}$');

  /// Validates [input].
  static Either<ValueFailure<String>, PhoneNumber> create(String input) {
    final cleaned = input.replaceAll(_separators, '');
    return _pattern.hasMatch(cleaned)
        ? right(PhoneNumber._internal(cleaned))
        : left(ValueFailure.invalidFormat(failedValue: input));
  }
}

/// Where a web link opens.
enum LinkMode {
  /// The user's default browser (or the app that handles the link).
  externalApp,

  /// An in-app browser sheet, so the user stays in the app.
  inApp,
}

/// A non-blank, bounded piece of text for an email subject or body.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class EmailText with _$EmailText {
  const new _();

  const factory _internal(String value) = _EmailText;

  /// Longest allowed text (mail clients truncate or refuse beyond this).
  static const int maxLength = 2000;

  /// Validates [input] (not blank, at most [maxLength] characters).
  static Either<ValueFailure<String>, EmailText> create(String input) =>
      switch (input.trim().length) {
        0 => left(ValueFailure.invalidFormat(failedValue: input)),
        > maxLength => left(
          ValueFailure.aboveMaximum(failedValue: input, max: '$maxLength'),
        ),
        _ => right(EmailText._internal(input.trim())),
      };
}
