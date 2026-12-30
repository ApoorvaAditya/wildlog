import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';

/// Creates the blocs the parks screens share ([ParksBloc] and
/// [VisitsBloc]) and loads both.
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
    ],
    child: child,
  );
}
