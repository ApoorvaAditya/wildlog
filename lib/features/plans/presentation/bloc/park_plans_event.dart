part of 'park_plans_bloc.dart';

/// Inputs to [ParkPlansBloc].
@freezed
sealed class ParkPlansEvent with _$ParkPlansEvent {
  /// Load (or reload after an error) the plans.
  const factory started() = ParkPlansStarted;

  /// The user wrote, changed or removed (no [text]) the plan of a park.
  const factory changed({
    required ParkId parkId,
    required Option<VisitNotes> text,
  }) = ParkPlanChanged;
}
