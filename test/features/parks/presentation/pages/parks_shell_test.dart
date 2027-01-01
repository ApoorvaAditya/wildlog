import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/parks_shell.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';

import '../../../../helpers/pump_app.dart';
import '../../../plans/helpers.dart';
import '../../../ranking/helpers.dart';
import 'parks_test_app.dart';

void main() {
  tearDown(getIt.reset);

  testWidgets('creates the shared bloc and loads the parks', (tester) async {
    final bloc = parksBlocWith(const ParksState.loading());
    final visits = visitsBlocWith(const VisitsState.loading());
    final ranking = rankingBlocWith(const RankingState.loading());
    final plans = plansBlocWith(const ParkPlansState.loading());
    getIt
      ..registerFactory<ParkPlansBloc>(() => plans)
      ..registerFactory<ParksBloc>(() => bloc)
      ..registerFactory<VisitsBloc>(() => visits)
      ..registerFactory<RankingBloc>(() => ranking);
    late ParksBloc provided;
    await tester.pumpApp(
      ParksShell(
        child: Builder(
          builder: (context) {
            provided = context.read<ParksBloc>();
            context
              ..read<VisitsBloc>()
              ..read<RankingBloc>()
              ..read<ParkPlansBloc>();
            return const SizedBox();
          },
        ),
      ),
    );
    expect(provided, same(bloc));
    verify(() => bloc.add(const ParksEvent.started())).called(1);
    verify(() => visits.add(const VisitsEvent.started())).called(1);
    // Each bloc is verified on its own.
    verify(() => ranking.add(const RankingEvent.started())).called(1);
    verify(() => plans.add(const ParkPlansEvent.started())).called(1);
  });

  test('routes have their locations', () {
    expect(const HomeRoute().location, '/');
    expect(const ParkRoute(parkId: 'zion').location, '/parks/zion');
  });
}
