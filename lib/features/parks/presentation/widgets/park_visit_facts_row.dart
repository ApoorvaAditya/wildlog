import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/stats/domain/entities/park_visit_facts.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The three facts about the user's visits to a park, as even cells side by
/// side, or one under the other at large text.
class ParkVisitFactsRow extends StatelessWidget {
  /// Shows [facts].
  const new(this.facts, {super.key});

  /// What to show.
  final ParkVisitFacts facts;

  /// From this share of the normal text size, the cells are one column.
  static const double _columnScale = 1.3;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final number = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final cells = [
      (l10n.parkFactOrder, number.format(facts.order)),
      (l10n.parkFactVisits, number.format(facts.visits)),
      (l10n.parkFactDays, number.format(facts.days)),
    ].map((fact) => _Cell(label: fact.$1, value: fact.$2)).toList();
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
        padding: EdgeInsets.all(context.spacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: context.spacing.xs,
          children: [
            Text(
              label,
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            Text(value, style: context.textTheme.headlineMedium),
          ],
        ),
      ),
    ),
  );
}
