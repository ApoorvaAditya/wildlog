import 'package:alchemist/alchemist.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/calendar_view.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/golden.dart';
import '../../../visits/helpers.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

Widget _screen({
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
}) => goldenScreen(
  MultiBlocProvider(
    providers: [
      BlocProvider<ParksBloc>.value(value: parksBlocWith(loadedOf())),
      BlocProvider<VisitsBloc>.value(
        value: visitsBlocWith(
          VisitsState.loaded(
            visits: [
              visitOf(first: '2027-01-04', last: '2027-01-09'),
              visitOf(id: 2, park: 'yosemite', first: '2027-01-09'),
              visitOf(id: 3, first: '2025-05-03'),
            ],
          ),
        ),
      ),
    ],
    child: CalendarView(clock: FakeClock(DateTime(2027, 1, 15))),
  ),
  theme: theme,
  textDirection: textDirection,
);

Future<void> main() async {
  await goldenTest(
    'CalendarView',
    fileName: 'calendar_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(name: 'light', child: _screen()),
        GoldenTestScenario(
          name: 'dark',
          child: _screen(theme: AppTheme.dark()),
        ),
        GoldenTestScenario.withTextScaleFactor(
          name: '2x text',
          textScaler: const TextScaler.linear(2),
          child: _screen(),
        ),
        GoldenTestScenario(
          name: 'right to left',
          child: _screen(textDirection: TextDirection.rtl),
        ),
      ],
    ),
  );
}
