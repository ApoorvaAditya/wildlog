import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_types.freezed.dart';

/// Names one onboarding step (`welcome`, `notifications`, `whats_new_1_2`):
/// lowercase letters, digits and `_`, starting with a letter, 1 to 40
/// characters. It is stored on disk, so a shipped name never changes.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class OnboardingStepId with _$OnboardingStepId {
  const new _();

  const factory _internal(String value) = _OnboardingStepId;

  static final RegExp _pattern = RegExp(r'^[a-z][a-z0-9_]{0,39}$');

  /// Validates [input].
  static Either<ValueFailure<String>, OnboardingStepId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(OnboardingStepId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// The steps a new user goes through, in order: at least one, with no step
/// twice.
///
/// To show something new in a later release (a "what's new" page), add a step
/// with a new name at the end: people who finished the earlier steps are asked
/// only for the new one.
///
/// `copyWith` is disabled: it would let callers swap in an invalid list.
@Freezed(copyWith: false)
abstract class OnboardingFlow with _$OnboardingFlow {
  const new _();

  const factory _internal(NonEmptyList<OnboardingStepId> steps) =
      _OnboardingFlow;

  /// The flow of [steps], or a failure when there are none or one repeats.
  static Either<ValueFailure<List<OnboardingStepId>>, OnboardingFlow> create(
    List<OnboardingStepId> steps,
  ) => steps.toSet().length != steps.length
      ? left(ValueFailure.invalidFormat(failedValue: steps))
      : NonEmptyList.fromList(steps)
            .map(OnboardingFlow._internal)
            .toEither(() => ValueFailure.invalidFormat(failedValue: steps));
}

/// Where a person is in the flow. Exactly one of these is true, so a screen
/// cannot be "pending" with nothing to show.
@freezed
sealed class OnboardingStatus with _$OnboardingStatus {
  /// [next] is still to be shown; [done] of [total] steps are finished.
  const factory pending({
    required OnboardingStepId next,
    required int done,
    required int total,
  }) = OnboardingPending;

  /// Every step is finished.
  const factory complete() = OnboardingComplete;
}
