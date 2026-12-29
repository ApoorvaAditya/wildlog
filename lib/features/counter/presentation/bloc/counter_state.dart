part of 'counter_bloc.dart';

/// Every state the counter screen can be in. Sealed, so UI `switch`es are
/// exhaustive and no state can go unhandled.
@freezed
sealed class CounterState with _$CounterState {
  /// Nothing requested yet.
  const factory initial() = CounterInitial;

  /// The counter is being loaded.
  const factory loading() = CounterLoading;

  /// A valid [counter] is available.
  const factory loaded(Counter counter) = CounterLoaded;

  /// The last operation failed with [failure]. Dispatch
  /// [CounterEvent.started] to recover.
  const factory error(CounterFailure failure) = CounterError;
}
