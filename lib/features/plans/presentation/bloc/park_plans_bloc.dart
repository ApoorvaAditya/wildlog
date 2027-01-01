import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/plans/application/change_park_plan.dart';
import 'package:wildlog/features/plans/application/get_park_plans.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

part 'park_plans_bloc.freezed.dart';
part 'park_plans_event.dart';
part 'park_plans_state.dart';

/// The user's plans for every park.
///
/// A change shows at once and is taken back if it cannot be saved. Events run
/// [sequential]ly so two quick changes cannot overwrite each other.
@injectable
class ParkPlansBloc extends Bloc<ParkPlansEvent, ParkPlansState> {
  /// Creates the bloc. Dispatch [ParkPlansEvent.started] to load the plans.
  new(this._getPlans, this._changePlan)
    : super(const ParkPlansState.initial()) {
    on<ParkPlansEvent>(_onEvent, transformer: sequential());
  }

  final GetParkPlans _getPlans;
  final ChangeParkPlan _changePlan;

  Future<void> _onEvent(ParkPlansEvent event, Emitter<ParkPlansState> emit) =>
      switch (event) {
        ParkPlansStarted() => _onStarted(emit),
        ParkPlanChanged(:final parkId, :final text) => _onChanged(
          parkId,
          text,
          emit,
        ),
      };

  Future<void> _onStarted(Emitter<ParkPlansState> emit) async {
    emit(const ParkPlansState.loading());
    final result = await _getPlans(const NoParams());
    emit(
      result.match(
        (failure) => switch (failure) {
          // Nothing of it can be shown; the next change replaces it.
          PlanCorrupted() => ParkPlansState.loaded(
            plans: ParkPlans.empty,
            loadFailure: Some(failure),
          ),
          PlanStorageFailure() => ParkPlansState.error(failure),
        },
        (plans) => ParkPlansState.loaded(plans: plans),
      ),
    );
  }

  // A plan can only be changed while it is shown.
  Future<void> _onChanged(
    ParkId parkId,
    Option<VisitNotes> text,
    Emitter<ParkPlansState> emit,
  ) => switch (state) {
    final ParkPlansLoaded current => _save(current, parkId, text, emit),
    ParkPlansInitial() ||
    ParkPlansLoading() ||
    ParkPlansError() => Future<void>.value(),
  };

  Future<void> _save(
    ParkPlansLoaded current,
    ParkId parkId,
    Option<VisitNotes> text,
    Emitter<ParkPlansState> emit,
  ) async {
    if (current.textOf(parkId) == text) return;
    // Forgetting the last failure lets the same one be reported again.
    emit(
      current.copyWith(
        saveFailure: const None(),
        pending: Some((parkId: parkId, text: text)),
      ),
    );
    final result = await _changePlan(
      ChangeParkPlanParams(parkId: parkId, text: text),
    );
    emit(
      result.match(
        // Back to the last saved plans, and say why.
        (failure) => current.copyWith(saveFailure: Some(failure)),
        (plans) => ParkPlansState.loaded(plans: plans),
      ),
    );
  }
}
