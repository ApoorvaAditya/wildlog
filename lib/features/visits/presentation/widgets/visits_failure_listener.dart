import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_failure_message.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Shows a snack bar whenever a visit could not be saved or deleted. The
/// form closes before the save ends, so the page under it says so.
class VisitsFailureListener extends StatelessWidget {
  /// Wraps [child].
  const new({required this.child, super.key});

  /// The screen.
  final Widget child;

  @override
  Widget build(BuildContext context) => BlocListener<VisitsBloc, VisitsState>(
    listenWhen: (previous, current) =>
        previous != current && _failureOf(current) != null,
    listener: (context, state) {
      final failure = _failureOf(state);
      if (failure == null) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(failure.message(context.l10n))));
    },
    child: child,
  );

  static VisitFailure? _failureOf(VisitsState state) => switch (state) {
    VisitsLoaded(:final failure) => failure.toNullable(),
    VisitsInitial() || VisitsLoading() || VisitsError() => null,
  };
}
