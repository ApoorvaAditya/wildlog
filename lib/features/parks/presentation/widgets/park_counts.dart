import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_card.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_parks_sheet.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The headline of the home screen: the parks visited out of all of them,
/// huge, with their share, then a card for each of the four statuses, which
/// lists the parks with it.
class ParkCounts extends StatelessWidget {
  /// Creates the counts of [overview].
  const new({required this.overview, required this.onParkSelected, super.key});

  /// The parks and statuses.
  final ParkOverview overview;

  /// Called with the park the user tapped in a status's list.
  final ValueChanged<Park> onParkSelected;

  /// The cards, two to a row.
  static const List<List<ParkStatus>> _rows = [
    [ParkStatus.completed, ParkStatus.mostlyComplete],
    [ParkStatus.needToGoBack, ParkStatus.notVisited],
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final counts = overview.counts;
    final total = overview.totalCount;
    final visited = overview.visitedCount;
    final share = visited / total;
    final muted = context.colorScheme.onSurfaceVariant;

    Future<void> list(ParkStatus status) async {
      final park = await showStatusParks(context, overview, status);
      if (park != null && context.mounted) onParkSelected(park);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.sm,
      children: [
        Semantics(
          container: true,
          liveRegion: true,
          label: l10n.parksVisitedSemanticLabel(visited, total, share),
          excludeSemantics: true,
          child: Column(
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: l10n.parksCountNumber(visited),
                      style: context.textTheme.displayLarge?.copyWith(
                        color: context.colorScheme.primary,
                      ),
                    ),
                    const TextSpan(text: ' '),
                    TextSpan(
                      text: l10n.parksCompletedOfTotal(total),
                      style: context.textTheme.headlineMedium?.copyWith(
                        color: muted,
                      ),
                    ),
                    const TextSpan(text: '  '),
                    TextSpan(
                      text: l10n.parksShare(share),
                      style: context.textTheme.titleMedium?.copyWith(
                        color: muted,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                l10n.parksVisitedCaption,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(color: muted),
              ),
            ],
          ),
        ),
        for (final row in _rows)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: context.spacing.sm,
              children: [
                for (final status in row)
                  Expanded(
                    child: _Counter(
                      status: status,
                      count: counts[status] ?? 0,
                      total: total,
                      onTap: () => unawaited(list(status)),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Counter extends StatelessWidget {
  const new({
    required this.status,
    required this.count,
    required this.total,
    required this.onTap,
  });

  final ParkStatus status;
  final int count;
  final int total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final share = count / total;
    final muted = context.colorScheme.onSurfaceVariant;
    return Semantics(
      container: true,
      button: true,
      label: l10n.parkStatusCountShare(status.label(l10n), count, share),
      hint: l10n.parkStatusCardHint,
      onTap: onTap,
      excludeSemantics: true,
      child: AppCard(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: context.spacing.sm,
              children: [
                StatusMark(status: status),
                Flexible(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: l10n.parksCountNumber(count),
                          style: context.textTheme.headlineSmall,
                        ),
                        const TextSpan(text: '  '),
                        TextSpan(
                          text: l10n.parksShare(share),
                          style: context.textTheme.labelMedium?.copyWith(
                            color: muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Text(
              status.label(l10n),
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall?.copyWith(color: muted),
            ),
          ],
        ),
      ),
    );
  }
}
