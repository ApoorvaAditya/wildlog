import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/application/get_park_overview.dart';
import 'package:wildlog/features/parks/application/set_park_status.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

part 'parks_bloc.freezed.dart';
part 'parks_event.dart';
part 'parks_state.dart';

/// The parks and the user's statuses, shared by the home screen and the park
/// pages, so a status set on a park page shows on the map at once.
///
/// Events run [sequential]ly so two quick status changes cannot overwrite
/// each other.
@injectable
class ParksBloc extends Bloc<ParksEvent, ParksState> {
  /// Creates the bloc. Dispatch [ParksEvent.started] to load the parks.
  new(this._getOverview, this._setStatus) : super(const ParksState.initial()) {
    on<ParksEvent>(_onEvent, transformer: sequential());
  }

  final GetParkOverview _getOverview;
  final SetParkStatus _setStatus;

  Future<void> _onEvent(ParksEvent event, Emitter<ParksState> emit) =>
      switch (event) {
        ParksStarted() => _onStarted(emit),
        ParksStatusChanged(:final parkId, :final status) => _onStatusChanged(
          parkId,
          status,
          emit,
        ),
      };

  Future<void> _onStarted(Emitter<ParksState> emit) async {
    emit(const ParksState.loading());
    final result = await _getOverview(const NoParams());
    emit(
      result.match(
        ParksState.error,
        (overview) => ParksState.loaded(overview: overview),
      ),
    );
  }

  // A status can only be set while parks are shown.
  Future<void> _onStatusChanged(
    ParkId parkId,
    ParkStatus status,
    Emitter<ParksState> emit,
  ) => switch (state) {
    final ParksLoaded current => _save(current, parkId, status, emit),
    ParksInitial() || ParksLoading() || ParksError() => Future<void>.value(),
  };

  Future<void> _save(
    ParksLoaded current,
    ParkId parkId,
    ParkStatus status,
    Emitter<ParksState> emit,
  ) async {
    final result = await _setStatus(
      SetParkStatusParams(parkId: parkId, status: status),
    );
    emit(
      result.match(
        // Keep showing the last saved statuses and report the failure.
        (failure) => current.copyWith(saveFailure: Some(failure)),
        (progress) => ParksState.loaded(
          overview: current.overview.copyWith(progress: progress),
        ),
      ),
    );
  }
}
