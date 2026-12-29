import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_texts.freezed.dart';

/// The localized words of the update prompt. The package has no strings of
/// its own: the app passes translations, and blank text cannot be built.
///
/// [body] may contain `{version}`, replaced by the available version.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class UpdatePromptTexts with _$UpdatePromptTexts {
  const new _();

  const factory _internal({
    required String title,
    required String body,
    required String updateLabel,
    required String laterLabel,
    required String ignoreLabel,
  }) = _UpdatePromptTexts;

  /// Longest allowed text.
  static const int maxLength = 300;

  /// Trims and validates every text (1 to [maxLength] characters).
  static Either<ValueFailure<String>, UpdatePromptTexts> create({
    required String title,
    required String body,
    required String updateLabel,
    required String laterLabel,
    required String ignoreLabel,
  }) {
    for (final text in [title, body, updateLabel, laterLabel, ignoreLabel]) {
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
      UpdatePromptTexts._internal(
        title: title.trim(),
        body: body.trim(),
        updateLabel: updateLabel.trim(),
        laterLabel: laterLabel.trim(),
        ignoreLabel: ignoreLabel.trim(),
      ),
    );
  }

  /// [body] with `{version}` replaced.
  String bodyFor(String version) => body.replaceAll('{version}', version);
}
