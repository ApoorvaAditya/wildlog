part of 'parks_bloc.dart';

/// Inputs to [ParksBloc].
@freezed
sealed class ParksEvent with _$ParksEvent {
  /// Load (or reload after an error) the parks and statuses.
  const factory started() = ParksStarted;

  /// The user set the park with [parkId] to [status].
  const factory statusChanged({
    required ParkId parkId,
    required ParkStatus status,
  }) = ParksStatusChanged;
}
