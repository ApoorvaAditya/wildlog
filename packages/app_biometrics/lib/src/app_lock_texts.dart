import 'package:app_biometrics/src/biometric_types.dart';
import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_lock_texts.freezed.dart';

/// The localized words of the lock screen. The package has no strings of its
/// own: the app passes translations, and blank text cannot be built.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AppLockTexts with _$AppLockTexts {
  const new _();

  const factory _internal({
    required String title,
    required String message,
    required String unlockLabel,
    required String failureMessage,
    required AuthReason reason,
  }) = _AppLockTexts;

  /// Longest allowed text.
  static const int maxLength = 300;

  /// Trims and validates every text (1 to [maxLength] characters). [reason]
  /// is the text of the system prompt.
  static Either<ValueFailure<String>, AppLockTexts> create({
    required String title,
    required String message,
    required String unlockLabel,
    required String failureMessage,
    required AuthReason reason,
  }) {
    for (final text in [title, message, unlockLabel, failureMessage]) {
      final length = text.trim().length;
      if (length == 0) {
        return left(ValueFailure.invalidFormat(failedValue: text));
      }
      if (length > maxLength) {
        return left(
          ValueFailure.aboveMaximum(failedValue: text, max: '$maxLength'),
        );
      }
    }
    return right(
      AppLockTexts._internal(
        title: title.trim(),
        message: message.trim(),
        unlockLabel: unlockLabel.trim(),
        failureMessage: failureMessage.trim(),
        reason: reason,
      ),
    );
  }
}
