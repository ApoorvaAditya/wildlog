import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// How an image is exposed to screen readers. Every `AppNetworkImage` must
/// choose one, so an image cannot silently lack semantics.
@immutable
sealed class ImageSemantics {
  const new _();

  /// The image conveys information: [text] describes it (1 to 150
  /// characters, localized by the caller).
  static Either<ValueFailure<String>, ImageSemantics> described(String text) {
    final trimmed = text.trim();
    return switch (trimmed.length) {
      0 => left(ValueFailure.invalidFormat(failedValue: text)),
      > 150 => left(ValueFailure.aboveMaximum(failedValue: text, max: '150')),
      _ => right(DescribedImage._(trimmed)),
    };
  }

  /// The image is decoration only; screen readers skip it.
  static const ImageSemantics decorative = DecorativeImage._();
}

/// An image with a description.
final class DescribedImage extends ImageSemantics {
  const new _(this.description) : super._();

  /// What the image shows.
  final String description;
}

/// A purely decorative image.
final class DecorativeImage extends ImageSemantics {
  const new _() : super._();
}
