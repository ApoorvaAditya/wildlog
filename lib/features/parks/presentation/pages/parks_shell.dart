import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/widgets/visited_status_listener.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';

/// Creates the blocs the parks screens share ([ParksBloc], [VisitsBloc],
/// [RankingBloc] and [ParkPlansBloc]) and loads them.
class ParksShell extends StatelessWidget {
  /// Wraps [child], the shell's navigator.
  const new({required this.child, super.key});

  /// The parks screens.
  final Widget child;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => getIt<ParksBloc>()..add(const ParksEvent.started()),
      ),
      BlocProvider(
        create: (_) => getIt<VisitsBloc>()..add(const VisitsEvent.started()),
      ),
      BlocProvider(
        create: (_) => getIt<RankingBloc>()..add(const RankingEvent.started()),
      ),
      BlocProvider(
        create: (_) =>
            getIt<ParkPlansBloc>()..add(const ParkPlansEvent.started()),
      ),
    ],
    child: VisitedStatusListener(child: child),
  );
}
