part of 'visits_bloc.dart';

/// Inputs to [VisitsBloc].
@freezed
sealed class VisitsEvent with _$VisitsEvent {
  /// Load (or reload after an error) the visits.
  const factory started() = VisitsStarted;

  /// The user saved [draft], a new visit or a change to one.
  const factory saved(VisitDraft draft) = VisitsSaved;

  /// The user deleted the visit with [id].
  const factory deleted(UniqueId id) = VisitsDeleted;
}
