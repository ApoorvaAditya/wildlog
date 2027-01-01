import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_parks_sheet.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The headline of the home screen: the parks visited out of all of them,
/// huge, with their share, then a bar split by the four statuses, over the
/// count of each, which lists the parks with it.
class ParkCounts extends StatelessWidget {
  /// Creates the counts of [overview].
  const new({required this.overview, required this.onParkSelected, super.key});

  /// The parks and statuses.
  final ParkOverview overview;

  /// Called with the park the user tapped in a status's list.
  final ValueChanged<Park> onParkSelected;

  /// From this share of the normal text size, the counts are two to a row.
  static const double _wrapScale = 1.15;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final counts = overview.counts;
    final total = overview.totalCount;
    final visited = overview.visitedCount;
    final share = visited / total;
    final muted = context.colorScheme.onSurfaceVariant;

    final isWrapped =
        MediaQuery.textScalerOf(context).scale(10) > 10 * _wrapScale;
    const statuses = ParkStatus.values;
    final rows = isWrapped
        ? [statuses.sublist(0, 2), statuses.sublist(2)]
        : [statuses];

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
        _StatusBar(counts: counts),
        for (final row in rows)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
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
      ],
    );
  }
}

/// All the parks as one bar, split by status. The counts below say the same.
class _StatusBar extends StatelessWidget {
  const new({required this.counts});

  final Map<ParkStatus, int> counts;

  static const double _height = 12;
  static const double _gap = 3;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final shown = [
      for (final status in ParkStatus.values)
        if (counts[status] case final int count when count > 0) (status, count),
    ];
    const end = Radius.circular(_height / 2);
    const joint = Radius.circular(2);
    return ExcludeSemantics(
      child: Row(
        spacing: _gap,
        children: [
          for (final (index, (status, count)) in shown.indexed)
            Expanded(
              flex: count,
              child: Container(
                height: _height,
                decoration: BoxDecoration(
                  color: switch (status) {
                    ParkStatus.completed ||
                    ParkStatus.needToGoBack => status.color(scheme),
                    // The same colour as completed, but less of it.
                    ParkStatus.mostlyComplete =>
                      status.color(scheme).withValues(alpha: 0.6),
                    ParkStatus.notVisited => scheme.surfaceContainerHigh,
                  },
                  border: status == ParkStatus.notVisited
                      ? Border.all(color: scheme.outlineVariant)
                      : null,
                  borderRadius: BorderRadiusDirectional.horizontal(
                    start: index == 0 ? end : joint,
                    end: index == shown.length - 1 ? end : joint,
                  ),
                ),
              ),
            ),
        ],
      ),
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
      child: InkWell(
        onTap: onTap,
        splashFactory: switch (UiStyle.of(context)) {
          UiStyle.apple => NoSplash.splashFactory,
          UiStyle.material => null,
        },
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: EdgeInsets.all(context.spacing.xs),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    spacing: context.spacing.xs,
                    children: [
                      StatusMark(status: status, size: 12),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: l10n.parksCountNumber(count),
                              style: context.textTheme.headlineSmall?.copyWith(
                                fontSize: 20,
                              ),
                            ),
                            const TextSpan(text: ' '),
                            TextSpan(
                              text: l10n.parksShare(share),
                              style: context.textTheme.labelSmall?.copyWith(
                                color: muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  status.shortLabel(l10n),
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodySmall?.copyWith(color: muted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
