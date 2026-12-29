import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'share_content.freezed.dart';

/// Text to share: trimmed, 1 to [maxLength] characters, with an optional
/// subject (used by email-like targets), at most 200 characters.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ShareText with _$ShareText {
  const new _();

  const factory _internal(String text, Option<String> subject) = _ShareText;

  /// Longest text that share targets handle reliably.
  static const int maxLength = 10000;

  /// Longest subject.
  static const int maxSubjectLength = 200;

  /// Validates [text] and, when given, [subject].
  static Either<ValueFailure<String>, ShareText> create(
    String text, {
    Option<String> subject = const None(),
  }) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return left(ValueFailure.invalidFormat(failedValue: text));
    }
    if (trimmed.length > maxLength) {
      return left(
        ValueFailure.aboveMaximum(failedValue: text, max: '$maxLength'),
      );
    }
    final cleanSubject = subject.map((s) => s.trim());
    final badSubject = cleanSubject.filter(
      (s) => s.isEmpty || s.length > maxSubjectLength,
    );
    return badSubject.match(
      () => right(ShareText._internal(trimmed, cleanSubject)),
      (s) => left(ValueFailure.invalidFormat(failedValue: s)),
    );
  }
}

/// A web link to share (always `http` or `https`).
@freezed
abstract class ShareLink with _$ShareLink {
  /// Shares [url].
  const factory(HttpUrl url) = _ShareLink;
}
