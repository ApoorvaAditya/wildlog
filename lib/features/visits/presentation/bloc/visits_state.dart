part of 'visits_bloc.dart';

/// Every state of the visits.
@freezed
sealed class VisitsState with _$VisitsState {
  /// Nothing requested yet.
  const factory initial() = VisitsInitial;

  /// The visits are being loaded.
  const factory loading() = VisitsLoading;

  /// The visits, newest first. [failure] is set when the last save or
  /// delete failed; the visits shown are the last saved ones.
  const factory loaded({
    required List<Visit> visits,
    @Default(None()) Option<VisitFailure> failure,
  }) = VisitsLoaded;

  /// The visits could not be loaded. Dispatch [VisitsEvent.started] to retry.
  const factory error(VisitFailure failure) = VisitsError;

  const new _();

  /// The visits to the park with [parkId], newest first; empty unless
  /// loaded.
  List<Visit> visitsTo(ParkId parkId) => switch (this) {
    VisitsLoaded(:final visits) => [
      for (final visit in visits)
        if (visit.parkId == parkId) visit,
    ],
    VisitsInitial() || VisitsLoading() || VisitsError() => const [],
  };
}
