import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/notice.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Shown while the parks load.
class ParksLoadingView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: CircularProgressIndicator.adaptive(
      semanticsLabel: context.l10n.loadingSemanticLabel,
    ),
  );
}

/// Shown when the parks could not be loaded, with a way to try again.
class ParksErrorView extends StatelessWidget {
  /// Creates the view for [failure].
  const new({required this.failure, super.key});

  /// What went wrong.
  final ParkFailure failure;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(context.spacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(AppIcons.error.of(context), color: context.colorScheme.error),
            SizedBox(height: context.spacing.sm),
            Semantics(
              liveRegion: true,
              child: Text(
                failure.message(l10n),
                textAlign: TextAlign.center,
                style: context.textTheme.bodyLarge,
              ),
            ),
            SizedBox(height: context.spacing.md),
            AdaptiveButton(
              label: l10n.retryButtonLabel,
              onPressed: () =>
                  context.read<ParksBloc>().add(const ParksEvent.started()),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tells the user whenever a status change could not be saved.
class ParksSaveFailureListener extends StatelessWidget {
  /// Wraps [child].
  const new({required this.child, super.key});

  /// The screen.
  final Widget child;

  @override
  Widget build(BuildContext context) => BlocListener<ParksBloc, ParksState>(
    listenWhen: (previous, current) =>
        previous != current && _saveFailureOf(current) != null,
    listener: (context, state) {
      final failure = _saveFailureOf(state);
      if (failure == null) return;
      showNotice(context, failure.message(context.l10n));
    },
    child: child,
  );

  static ParkFailure? _saveFailureOf(ParksState state) => switch (state) {
    ParksLoaded(:final saveFailure) => saveFailure.toNullable(),
    ParksInitial() || ParksLoading() || ParksError() => null,
  };
}
