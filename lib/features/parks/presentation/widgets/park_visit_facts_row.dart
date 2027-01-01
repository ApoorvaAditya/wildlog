import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/stats/domain/entities/park_visit_facts.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The user's numbers for a park: its place in their ranking and what their
/// visits say. Even cells side by side, or one under the other at large text.
class ParkVisitFactsRow extends StatelessWidget {
  /// Shows [rank] and [facts], leaving out the ones there are none of.
  const new({required this.rank, required this.facts, super.key});

  /// The park's place in the ranking, from 1.
  final Option<int> rank;

  /// What the visits say.
  final Option<ParkVisitFacts> facts;

  /// From this share of the normal text size, the cells are one column.
  static const double _columnScale = 1.3;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final number = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final cells = [
      if (rank case Some(value: final rank)) (l10n.parkFactRank, rank),
      if (facts case Some(value: final facts)) ...[
        (l10n.parkFactOrder, facts.order),
        (l10n.parkFactVisits, facts.visits),
        (l10n.parkFactDays, facts.days),
      ],
    ].map((f) => _Cell(label: f.$1, value: number.format(f.$2))).toList();
    if (MediaQuery.textScalerOf(context).scale(10) > 10 * _columnScale) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: cells,
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [for (final cell in cells) Expanded(child: cell)],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.xs,
          vertical: context.spacing.sm,
        ),
        // From the top, so that the numbers are in one line when a label
        // takes two.
        child: Column(
          children: [
            Text(value, style: context.textTheme.headlineMedium),
            Text(
              label,
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
