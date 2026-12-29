part of 'counter_bloc.dart';

/// Inputs to [CounterBloc].
@freezed
sealed class CounterEvent with _$CounterEvent {
  /// Load (or reload after an error) the saved counter.
  const factory started() = CounterStarted;

  /// The user asked to increase the counter.
  const factory incrementPressed() = CounterIncrementPressed;

  /// The user asked to decrease the counter.
  const factory decrementPressed() = CounterDecrementPressed;
}
