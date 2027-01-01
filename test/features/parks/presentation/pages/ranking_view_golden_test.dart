import 'package:alchemist/alchemist.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/ranking_view.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/golden.dart';
import '../../../ranking/helpers.dart';
import '../../../visits/helpers.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

Widget _screen({
  List<String> ranked = const ['zion', 'yosemite'],
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
  bool visited = true,
}) => goldenScreen(
  MultiBlocProvider(
    providers: [
      BlocProvider<ParksBloc>.value(
        value: parksBlocWith(
          loadedOf({
            if (visited) ...{
              'zion': ParkStatus.completed,
              'yosemite': ParkStatus.needToGoBack,
            },
          }),
        ),
      ),
      BlocProvider<VisitsBloc>.value(
        value: visitsBlocWith(
          VisitsState.loaded(
            visits: [
              if (visited) ...[
                visitOf(first: '2026-05-01', last: '2026-05-05'),
                visitOf(id: 2),
              ],
            ],
          ),
        ),
      ),
      BlocProvider<RankingBloc>.value(value: rankingBlocWith(rankedOf(ranked))),
    ],
    child: const RankingView(),
  ),
  theme: theme,
  textDirection: textDirection,
);

Future<void> main() async {
  await goldenTest(
    'RankingView',
    fileName: 'ranking_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(name: 'light', child: _screen()),
        GoldenTestScenario(
          name: 'dark',
          child: _screen(theme: AppTheme.dark()),
        ),
        GoldenTestScenario(
          name: 'nowhere visited',
          child: _screen(visited: false),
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
