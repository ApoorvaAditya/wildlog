part of 'parks_bloc.dart';

/// Every state of the parks screens.
@freezed
sealed class ParksState with _$ParksState {
  /// Nothing requested yet.
  const factory initial() = ParksInitial;

  /// The parks are being loaded.
  const factory loading() = ParksLoading;

  /// The parks and statuses of one of [countries] are shown. [saveFailure]
  /// is set when the last status change could not be saved; the shown
  /// statuses are the last saved ones.
  const factory loaded({
    required NonEmptyList<Country> countries,
    required ParkOverview overview,
    @Default(None()) Option<ParkFailure> saveFailure,
  }) = ParksLoaded;

  /// The parks could not be loaded. Dispatch [ParksEvent.started] to retry.
  const factory error(ParkFailure failure) = ParksError;
}
