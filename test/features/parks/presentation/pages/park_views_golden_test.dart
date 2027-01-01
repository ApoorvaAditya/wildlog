import 'package:alchemist/alchemist.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/home_view.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/fake_share.dart';
import '../../../../helpers/golden.dart';
import '../../../plans/helpers.dart';
import '../../../ranking/helpers.dart';
import '../../../visits/helpers.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

Widget _screen(
  Widget page, {
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
}) => goldenScreen(
  MultiBlocProvider(
    providers: [
      BlocProvider<ParksBloc>.value(
        value: parksBlocWith(
          loadedOf({
            'zion': ParkStatus.completed,
            'yosemite': ParkStatus.needToGoBack,
          }),
        ),
      ),
      BlocProvider<VisitsBloc>.value(
        value: visitsBlocWith(
          VisitsState.loaded(
            visits: [
              fullVisit(),
              visitOf(id: 2, first: '2024-05-03'),
            ],
          ),
        ),
      ),
      BlocProvider<RankingBloc>.value(
        value: rankingBlocWith(rankedOf(['yosemite', 'zion'])),
      ),
      BlocProvider<ParkPlansBloc>.value(
        value: plansBlocWith(plannedOf({'zion': 'The Narrows'})),
      ),
    ],
    child: page,
  ),
  theme: theme,
  textDirection: textDirection,
);

Future<void> main() async {
  await goldenTest(
    'HomeView',
    fileName: 'home_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'map / light',
          child: _screen(HomeView(share: FakeShareService())),
        ),
        GoldenTestScenario(
          name: 'map / dark',
          child: _screen(
            HomeView(share: FakeShareService()),
            theme: AppTheme.dark(),
          ),
        ),
        GoldenTestScenario.withTextScaleFactor(
          name: 'map / 2x text',
          textScaler: const TextScaler.linear(2),
          child: _screen(HomeView(share: FakeShareService())),
        ),
        GoldenTestScenario(
          name: 'map / right to left',
          child: _screen(
            HomeView(share: FakeShareService()),
            textDirection: TextDirection.rtl,
          ),
        ),
      ],
    ),
  );

  await goldenTest(
    'ParkView',
    fileName: 'park_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'light',
          child: _screen(const ParkView(parkId: 'zion')),
        ),
        GoldenTestScenario(
          name: 'dark',
          child: _screen(
            const ParkView(parkId: 'zion'),
            theme: AppTheme.dark(),
          ),
        ),
        GoldenTestScenario.withTextScaleFactor(
          name: '2x text',
          textScaler: const TextScaler.linear(2),
          child: _screen(const ParkView(parkId: 'zion')),
        ),
        GoldenTestScenario(
          name: 'right to left',
          child: _screen(
            const ParkView(parkId: 'zion'),
            textDirection: TextDirection.rtl,
          ),
        ),
      ],
    ),
  );
}
