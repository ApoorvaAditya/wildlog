import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'skeleton_label.freezed.dart';

/// What a screen reader says while a skeleton is shown ("Loading posts"):
/// trimmed, 1 to [maxLength] characters. Every `Skeleton` requires one, so
/// a loading placeholder can never be silent.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class SkeletonLabel with _$SkeletonLabel {
  const new _();

  const factory _internal(String value) = _SkeletonLabel;

  /// Longest allowed label.
  static const int maxLength = 100;

  /// Trims and validates [input] (localized by the caller).
  static Either<ValueFailure<String>, SkeletonLabel> create(String input) {
    final trimmed = input.trim();
    return switch (trimmed.length) {
      0 => left(ValueFailure.invalidFormat(failedValue: input)),
      > maxLength => left(
        ValueFailure.aboveMaximum(failedValue: input, max: '$maxLength'),
      ),
      _ => right(SkeletonLabel._internal(trimmed)),
    };
  }
}
