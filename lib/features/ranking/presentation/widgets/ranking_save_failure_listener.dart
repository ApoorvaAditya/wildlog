import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/ranking/presentation/l10n/ranking_presentation.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Shows a snack bar whenever a change of the ranking could not be saved.
class RankingSaveFailureListener extends StatelessWidget {
  /// Wraps [child].
  const new({required this.child, super.key});

  /// The screen.
  final Widget child;

  @override
  Widget build(BuildContext context) => BlocListener<RankingBloc, RankingState>(
    listenWhen: (previous, current) =>
        previous != current && _saveFailureOf(current) != null,
    listener: (context, state) {
      final failure = _saveFailureOf(state);
      if (failure == null) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(failure.message(context.l10n))));
    },
    child: child,
  );

  static RankingFailure? _saveFailureOf(RankingState state) => switch (state) {
    RankingLoaded(:final saveFailure) => saveFailure.toNullable(),
    RankingInitial() || RankingLoading() || RankingError() => null,
  };
}
