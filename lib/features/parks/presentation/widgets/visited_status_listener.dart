import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';

/// Marks a park as [ParkStatus.needToGoBack] once a visit to it is saved, if
/// it was still [ParkStatus.notVisited], so the counts and the ranking agree.
/// A status the user chose is never changed.
///
/// Expects a [ParksBloc] and a [VisitsBloc] above it.
class VisitedStatusListener extends StatelessWidget {
  /// Wraps [child].
  const new({required this.child, super.key});

  /// The parks screens.
  final Widget child;

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<VisitsBloc, VisitsState>(
        listener: (context, visits) => _mark(context.read<ParksBloc>(), visits),
      ),
      // The parks can be loaded after the visits.
      BlocListener<ParksBloc, ParksState>(
        listenWhen: (previous, current) =>
            previous is! ParksLoaded && current is ParksLoaded,
        listener: (context, _) =>
            _mark(context.read<ParksBloc>(), context.read<VisitsBloc>().state),
      ),
    ],
    child: child,
  );

  static void _mark(ParksBloc parks, VisitsState visits) {
    if (parks.state case ParksLoaded(:final overview)) {
      for (final park in overview.catalog.parks.items) {
        if (!overview.statusOf(park).isVisited &&
            visits.visitsTo(park.id).isNotEmpty) {
          parks.add(
            ParksEvent.statusChanged(
              parkId: park.id,
              status: ParkStatus.needToGoBack,
            ),
          );
        }
      }
    }
  }
}
