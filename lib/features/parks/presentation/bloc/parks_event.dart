part of 'parks_bloc.dart';

/// Inputs to [ParksBloc].
@freezed
sealed class ParksEvent with _$ParksEvent {
  /// Load (or reload after an error) the countries, and the parks and
  /// statuses of the first.
  const factory started() = ParksStarted;

  /// The user chose to see the parks of [country].
  const factory countryChosen(Country country) = ParksCountryChosen;

  /// The user set the park with [parkId] to [status].
  const factory statusChanged({
    required ParkId parkId,
    required ParkStatus status,
  }) = ParksStatusChanged;
}
