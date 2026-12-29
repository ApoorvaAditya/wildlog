import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/counter/application/decrement_counter.dart';
import 'package:template/features/counter/application/get_counter.dart';
import 'package:template/features/counter/application/increment_counter.dart';
import 'package:template/features/counter/domain/entities/counter.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';

part 'counter_bloc.freezed.dart';
part 'counter_event.dart';
part 'counter_state.dart';

/// Turns counter UI events into use-case calls and use-case results into
/// [CounterState]s.
///
/// Events are processed [sequential]ly so rapid taps cannot interleave their
/// read-modify-write cycles.
@injectable
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  /// Creates the bloc. Dispatch [CounterEvent.started] to load the counter.
  new(this._getCounter, this._incrementCounter, this._decrementCounter)
    : super(const CounterState.initial()) {
    on<CounterEvent>(_onEvent, transformer: sequential());
  }

  final GetCounter _getCounter;
  final IncrementCounter _incrementCounter;
  final DecrementCounter _decrementCounter;

  Future<void> _onEvent(CounterEvent event, Emitter<CounterState> emit) =>
      switch (event) {
        CounterStarted() => _onStarted(emit),
        CounterIncrementPressed() => _run(_incrementCounter, emit),
        CounterDecrementPressed() => _run(_decrementCounter, emit),
      };

  Future<void> _onStarted(Emitter<CounterState> emit) async {
    emit(const CounterState.loading());
    await _run(_getCounter, emit);
  }

  Future<void> _run(
    UseCase<CounterFailure, Counter, NoParams> useCase,
    Emitter<CounterState> emit,
  ) async {
    final result = await useCase(const NoParams());
    emit(result.match(CounterState.error, CounterState.loaded));
  }
}
