import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/parks/presentation/widgets/main_scaffold.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_list.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The ranking tab: every park of the country, in a list. Expects a
/// [ParksBloc] above it.
class RankingView extends StatelessWidget {
  /// Creates the screen.
  const new({super.key});

  @override
  Widget build(BuildContext context) => MainScaffold(
    tab: MainTab.ranking,
    body: BlocBuilder<ParksBloc, ParksState>(
      builder: (context, state) => switch (state) {
        ParksInitial() || ParksLoading() => const ParksLoadingView(),
        ParksLoaded(:final overview) => ConstrainedContent(
          child: ListView(
            padding: EdgeInsets.symmetric(vertical: context.spacing.md),
            children: [
              ParkList(
                overview: overview,
                onParkSelected: (park) =>
                    ParkRoute(parkId: park.id.value).push<void>(context),
              ),
            ],
          ),
        ),
        ParksError(:final failure) => ParksErrorView(failure: failure),
      },
    ),
  );
}
