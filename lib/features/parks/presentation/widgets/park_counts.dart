import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The headline of the home screen: the parks completed, huge and in blaze,
/// then a counter for each other status.
class ParkCounts extends StatelessWidget {
  /// Creates the counts of [overview].
  const new({required this.overview, super.key});

  /// The parks and statuses.
  final ParkOverview overview;

  static const List<ParkStatus> _counters = [
    ParkStatus.mostlyComplete,
    ParkStatus.needToGoBack,
    ParkStatus.notVisited,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final counts = overview.counts;
    final completed = counts[ParkStatus.completed] ?? 0;
    return Padding(
      padding: EdgeInsets.all(context.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            container: true,
            liveRegion: true,
            label: l10n.parksCompletedSemanticLabel(
              completed,
              overview.totalCount,
            ),
            excludeSemantics: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: l10n.parksCountNumber(completed),
                        style: context.textTheme.displayLarge?.copyWith(
                          color: context.colorScheme.primary,
                        ),
                      ),
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: l10n.parksCompletedOfTotal(overview.totalCount),
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  l10n.parksCompletedCaption,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: context.spacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (index, status) in _counters.indexed) ...[
                if (index > 0) SizedBox(width: context.spacing.sm),
                Expanded(
                  child: _Counter(status: status, count: counts[status] ?? 0),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _Counter extends StatelessWidget {
  const new({required this.status, required this.count});

  final ParkStatus status;
  final int count;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      container: true,
      label: l10n.parkStatusCount(status.label(l10n), count),
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.spacing.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  StatusMark(status: status),
                  SizedBox(width: context.spacing.xs),
                  Flexible(
                    child: Text(
                      l10n.parksCountNumber(count),
                      style: context.textTheme.headlineSmall,
                    ),
                  ),
                ],
              ),
              Text(
                status.label(l10n),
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
}
