import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_types.freezed.dart';

/// Notification text: trimmed, 1 to [maxLength] characters. Used for titles,
/// bodies and the Android channel name, so a blank notification cannot be
/// shown.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class NotificationText with _$NotificationText {
  const new _();

  const factory _internal(String value) = _NotificationText;

  /// Longest allowed text.
  static const int maxLength = 500;

  /// Trims and validates [input].
  static Either<ValueFailure<String>, NotificationText> create(String input) {
    final trimmed = input.trim();
    return switch (trimmed.length) {
      0 => left(ValueFailure.invalidFormat(failedValue: input)),
      > maxLength => left(
        ValueFailure.aboveMaximum(failedValue: input, max: '$maxLength'),
      ),
      _ => right(NotificationText._internal(trimmed)),
    };
  }
}

/// A notification identifier: a positive 31-bit integer (the platforms'
/// limit). Showing a notification with the same id replaces the previous one.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class NotificationId with _$NotificationId {
  const new _();

  const factory _internal(int value) = _NotificationId;

  /// Largest id the platforms accept.
  static const int maxValue = 2147483647;

  /// Validates [input].
  static Either<ValueFailure<int>, NotificationId> create(int input) =>
      switch (input) {
        < 1 => left(ValueFailure.belowMinimum(failedValue: input, min: 1)),
        > maxValue => left(
          ValueFailure.aboveMaximum(failedValue: input, max: maxValue),
        ),
        _ => right(NotificationId._internal(input)),
      };
}

/// What to show.
@freezed
abstract class NotificationContent with _$NotificationContent {
  /// Creates content from a validated [title] (the headline) and [body] (the
  /// message).
  const factory({
    required NotificationText title,
    required NotificationText body,
  }) = _NotificationContent;
}
