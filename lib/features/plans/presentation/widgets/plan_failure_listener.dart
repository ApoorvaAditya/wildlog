import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/notice.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/plans/presentation/l10n/plan_failure_message.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Shows a notice whenever a change of a plan could not be saved.
class PlanSaveFailureListener extends StatelessWidget {
  /// Wraps [child].
  const new({required this.child, super.key});

  /// What the plans are shown in.
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocListener<ParkPlansBloc, ParkPlansState>(
        listenWhen: (previous, current) =>
            previous != current && _saveFailureOf(current) != null,
        listener: (context, state) {
          final failure = _saveFailureOf(state);
          if (failure == null) return;
          showNotice(context, failure.message(context.l10n));
        },
        child: child,
      );

  static PlanFailure? _saveFailureOf(ParkPlansState state) => switch (state) {
    ParkPlansLoaded(:final saveFailure) => saveFailure.toNullable(),
    ParkPlansInitial() || ParkPlansLoading() || ParkPlansError() => null,
  };
}
