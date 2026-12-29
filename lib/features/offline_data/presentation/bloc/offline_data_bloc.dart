import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/offline_data/application/clear_offline_data.dart';

part 'offline_data_bloc.freezed.dart';
part 'offline_data_event.dart';
part 'offline_data_state.dart';

/// Clears the offline copies when asked and reports how it went.
@injectable
class OfflineDataBloc extends Bloc<OfflineDataEvent, OfflineDataState> {
  /// Creates the bloc.
  new(this._clearOfflineData) : super(const OfflineDataState.idle()) {
    on<OfflineDataEvent>(_onEvent, transformer: droppable());
  }

  final ClearOfflineData _clearOfflineData;

  Future<void> _onEvent(
    OfflineDataEvent event,
    Emitter<OfflineDataState> emit,
  ) => switch (event) {
    OfflineDataClearPressed() => _onClear(emit),
  };

  Future<void> _onClear(Emitter<OfflineDataState> emit) async {
    emit(const OfflineDataState.clearing());
    final result = await _clearOfflineData(const NoParams());
    emit(
      result.match(
        (_) => const OfflineDataState.failed(),
        (_) => const OfflineDataState.cleared(),
      ),
    );
  }
}
