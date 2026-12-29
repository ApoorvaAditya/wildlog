import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sheet_texts.freezed.dart';

/// The localized words with which screen readers describe the handle of a
/// sheet. The package has no strings of its own: the app passes translations,
/// and blank text cannot be built.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class SheetTexts with _$SheetTexts {
  const new _();

  const factory _internal({
    required String handle,
    required String peek,
    required String half,
    required String full,
  }) = _SheetTexts;

  /// Longest allowed text.
  static const int maxLength = 100;

  /// Trims and validates every text (1 to [maxLength] characters).
  ///
  /// [handle] names the control, e.g. "Size of the panel". The others are its
  /// values, e.g. "Small", "Half of the screen" and "Whole screen".
  static Either<ValueFailure<String>, SheetTexts> create({
    required String handle,
    required String peek,
    required String half,
    required String full,
  }) {
    for (final text in [handle, peek, half, full]) {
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
      SheetTexts._internal(
        handle: handle.trim(),
        peek: peek.trim(),
        half: half.trim(),
        full: full.trim(),
      ),
    );
  }
}
