import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/parks/presentation/widgets/main_scaffold.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/ranking/presentation/widgets/ranking_list.dart';
import 'package:wildlog/features/ranking/presentation/widgets/ranking_save_failure_listener.dart';

/// The ranking tab: the parks the user has been to, in their order. Expects a
/// [ParksBloc], a `VisitsBloc` and a `RankingBloc` above it.
class RankingView extends StatelessWidget {
  /// Creates the screen.
  const new({super.key});

  @override
  Widget build(BuildContext context) => MainScaffold(
    tab: MainTab.ranking,
    slivers: [
      RankingSaveFailureListener(
        child: BlocBuilder<ParksBloc, ParksState>(
          builder: (context, state) => switch (state) {
            ParksInitial() || ParksLoading() => const SliverFillRemaining(
              hasScrollBody: false,
              child: ParksLoadingView(),
            ),
            ParksLoaded(:final overview) => RankingList(
              overview: overview,
              onParkSelected: (park) =>
                  ParkRoute(parkId: park.id.value).push<void>(context),
            ),
            ParksError(:final failure) => SliverFillRemaining(
              hasScrollBody: false,
              child: ParksErrorView(failure: failure),
            ),
          },
        ),
      ),
    ],
  );
}
