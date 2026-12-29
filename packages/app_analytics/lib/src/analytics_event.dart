import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_event.freezed.dart';

/// A validated name for an event or a parameter: `snake_case`, starts with a
/// letter, 1 to 40 characters. Backends reject anything else.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AnalyticsName with _$AnalyticsName {
  const new _();

  const factory _internal(String value) = _AnalyticsName;

  static final RegExp _pattern = RegExp(r'^[a-z][a-z0-9_]{0,39}$');

  /// Validates [input].
  static Either<ValueFailure<String>, AnalyticsName> create(String input) =>
      _pattern.hasMatch(input)
      ? right(AnalyticsName._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// A parameter value. Only text (up to [maxTextLength] characters), finite
/// numbers and flags exist: nothing else can be sent.
@immutable
sealed class AnalyticsValue {
  const new _();

  /// Longest allowed text value.
  static const int maxTextLength = 100;

  /// A text value.
  static Either<ValueFailure<String>, AnalyticsValue> text(String value) =>
      value.length <= maxTextLength
      ? right(AnalyticsText._(value))
      : left(
          ValueFailure.aboveMaximum(failedValue: value, max: '$maxTextLength'),
        );

  /// A number; NaN and infinities are rejected.
  static Either<ValueFailure<num>, AnalyticsValue> number(num value) =>
      value.isFinite
      ? right(AnalyticsNumber._(value))
      : left(ValueFailure.invalidFormat(failedValue: value));

  /// A flag.
  static AnalyticsValue flag({required bool value}) => AnalyticsFlag._(value);
}

/// Text parameter value.
final class AnalyticsText extends AnalyticsValue {
  const new _(this.value) : super._();

  /// The text.
  final String value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is AnalyticsText && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

/// Numeric parameter value.
final class AnalyticsNumber extends AnalyticsValue {
  const new _(this.value) : super._();

  /// The number (finite).
  final num value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnalyticsNumber && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

/// Boolean parameter value.
final class AnalyticsFlag extends AnalyticsValue {
  const new _(this.value) : super._();

  /// The flag.
  final bool value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is AnalyticsFlag && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

/// A tracked event: a validated [name] and at most [maxParameters] validated
/// parameters.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AnalyticsEvent with _$AnalyticsEvent {
  const new _();

  const factory _internal(
    AnalyticsName name,
    Map<AnalyticsName, AnalyticsValue> parameters,
  ) = _AnalyticsEvent;

  /// Most parameters one event may carry.
  static const int maxParameters = 25;

  /// Validates the number of [parameters].
  static Either<ValueFailure<int>, AnalyticsEvent> create(
    AnalyticsName name, {
    Map<AnalyticsName, AnalyticsValue> parameters = const {},
  }) => parameters.length <= maxParameters
      ? right(AnalyticsEvent._internal(name, Map.unmodifiable(parameters)))
      : left(
          ValueFailure.aboveMaximum(
            failedValue: parameters.length,
            max: maxParameters,
          ),
        );
}
