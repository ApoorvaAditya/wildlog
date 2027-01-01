part of 'park_plans_bloc.dart';

/// A plan that is shown but not saved yet.
typedef PendingPlan = ({ParkId parkId, Option<VisitNotes> text});

/// Every state of the plans.
@freezed
sealed class ParkPlansState with _$ParkPlansState {
  const new _();

  /// Nothing requested yet.
  const factory initial() = ParkPlansInitial;

  /// The plans are being loaded.
  const factory loading() = ParkPlansLoading;

  /// [plans] are what is saved, with the change being saved in [pending].
  /// [saveFailure] is set when the last change could not be saved, and
  /// [loadFailure] while stored plans that could not be read have not been
  /// replaced.
  const factory loaded({
    required ParkPlans plans,
    @Default(None()) Option<PendingPlan> pending,
    @Default(None()) Option<PlanFailure> saveFailure,
    @Default(None()) Option<PlanFailure> loadFailure,
  }) = ParkPlansLoaded;

  /// The plans could not be read. Dispatch [ParkPlansEvent.started] to retry.
  const factory error(PlanFailure failure) = ParkPlansError;
}

/// What loaded plans show.
extension ParkPlansLoadedText on ParkPlansLoaded {
  /// The plan of the park with [parkId], the one being saved if there is one.
  Option<VisitNotes> textOf(ParkId parkId) => switch (pending) {
    Some(value: final shown) when shown.parkId == parkId => shown.text,
    _ => plans.textOf(parkId),
  };
}
