import 'package:alchemist/alchemist.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/features/counter/presentation/bloc/counter_bloc.dart';
import 'package:template/features/counter/presentation/pages/counter_view.dart';
import 'package:template/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/golden.dart';

class _MockCounterBloc extends MockBloc<CounterEvent, CounterState>
    implements CounterBloc;

Widget _view(
  CounterState state, {
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
}) {
  final bloc = _MockCounterBloc();
  whenListen(bloc, const Stream<CounterState>.empty(), initialState: state);
  return goldenScreen(
    BlocProvider<CounterBloc>.value(value: bloc, child: const CounterView()),
    theme: theme,
    textDirection: textDirection,
  );
}

Future<void> main() async {
  await goldenTest(
    'CounterView',
    fileName: 'counter_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'loaded / light',
          child: _view(CounterState.loaded(counterOf(42))),
        ),
        GoldenTestScenario(
          name: 'loaded / dark',
          child: _view(
            CounterState.loaded(counterOf(42)),
            theme: AppTheme.dark(),
          ),
        ),
        GoldenTestScenario(
          name: 'at minimum (decrease disabled)',
          child: _view(CounterState.loaded(counterOf(0))),
        ),
        GoldenTestScenario(
          name: 'error',
          child: _view(const CounterState.error(CounterFailure.storage())),
        ),
        GoldenTestScenario.withTextScaleFactor(
          name: 'loaded / 2x text',
          textScaler: const TextScaler.linear(2),
          child: _view(CounterState.loaded(counterOf(123456))),
        ),
        GoldenTestScenario(
          name: 'loaded / right to left',
          child: _view(
            CounterState.loaded(counterOf(42)),
            textDirection: TextDirection.rtl,
          ),
        ),
        GoldenTestScenario.withTextScaleFactor(
          name: 'error / 2x text',
          textScaler: const TextScaler.linear(2),
          child: _view(const CounterState.error(CounterFailure.storage())),
        ),
        GoldenTestScenario(
          name: 'loaded / high contrast',
          child: _view(
            CounterState.loaded(counterOf(42)),
            theme: AppTheme.highContrastLight(),
          ),
        ),
      ],
    ),
  );
}
