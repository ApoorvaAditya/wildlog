import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';

/// Creates the [ParksBloc] the parks screens share, and loads the parks.
class ParksShell extends StatelessWidget {
  /// Wraps [child], the shell's navigator.
  const new({required this.child, super.key});

  /// The parks screens.
  final Widget child;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<ParksBloc>()..add(const ParksEvent.started()),
    child: child,
  );
}
