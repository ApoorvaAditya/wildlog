import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/visits/application/visit_use_cases.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/entities/visit_draft.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';

part 'visits_bloc.freezed.dart';
part 'visits_event.dart';
part 'visits_state.dart';

/// The user's visits, shared by the park pages and the visit form, so a
/// saved visit shows on its park's page at once.
///
/// Events run [sequential]ly so two quick saves cannot overwrite each other.
@injectable
class VisitsBloc extends Bloc<VisitsEvent, VisitsState> {
  /// Creates the bloc. Dispatch [VisitsEvent.started] to load the visits.
  new(this._getVisits, this._saveVisit, this._deleteVisit)
    : super(const VisitsState.initial()) {
    on<VisitsEvent>(_onEvent, transformer: sequential());
  }

  final GetVisits _getVisits;
  final SaveVisit _saveVisit;
  final DeleteVisit _deleteVisit;

  Future<void> _onEvent(VisitsEvent event, Emitter<VisitsState> emit) =>
      switch (event) {
        VisitsStarted() => _onStarted(emit),
        VisitsSaved(:final draft) => _change(() => _saveVisit(draft), emit),
        VisitsDeleted(:final id) => _change(() => _deleteVisit(id), emit),
      };

  Future<void> _onStarted(Emitter<VisitsState> emit) async {
    emit(const VisitsState.loading());
    final result = await _getVisits(const NoParams());
    emit(
      result.match(
        VisitsState.error,
        (visits) => VisitsState.loaded(visits: visits),
      ),
    );
  }

  // Changes are only possible while visits are shown.
  Future<void> _change(
    Future<Either<VisitFailure, List<Visit>>> Function() run,
    Emitter<VisitsState> emit,
  ) => switch (state) {
    final VisitsLoaded current => _apply(current, run, emit),
    VisitsInitial() || VisitsLoading() || VisitsError() => Future<void>.value(),
  };

  Future<void> _apply(
    VisitsLoaded current,
    Future<Either<VisitFailure, List<Visit>>> Function() run,
    Emitter<VisitsState> emit,
  ) async {
    final result = await run();
    emit(
      result.match(
        // Keep showing the last saved visits and report the failure.
        (failure) => current.copyWith(failure: Some(failure)),
        (visits) => VisitsState.loaded(visits: visits),
      ),
    );
  }
}
