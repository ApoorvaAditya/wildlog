import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_dot.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// How many parks the user has visited, and how many have each status.
class ParkCounts extends StatelessWidget {
  /// Creates the counts of [overview].
  const new({required this.overview, super.key});

  /// The parks and statuses.
  final ParkOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final counts = overview.counts;
    return Padding(
      padding: EdgeInsets.all(context.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            container: true,
            liveRegion: true,
            label: l10n.parksVisitedSemanticLabel(
              overview.visitedCount,
              overview.totalCount,
            ),
            excludeSemantics: true,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: l10n.parksVisitedNumber(overview.visitedCount),
                    style: context.textTheme.displaySmall,
                  ),
                  const TextSpan(text: ' '),
                  TextSpan(
                    text: l10n.parksVisitedOfTotal(overview.totalCount),
                    style: context.textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: context.spacing.sm),
          Wrap(
            spacing: context.spacing.md,
            runSpacing: context.spacing.xs,
            children: [
              for (final status in ParkStatus.values)
                Text.rich(
                  TextSpan(
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                            end: context.spacing.xs,
                          ),
                          child: StatusDot(status: status),
                        ),
                      ),
                      TextSpan(
                        text: l10n.parkStatusCount(
                          status.label(l10n),
                          counts[status] ?? 0,
                        ),
                      ),
                    ],
                  ),
                  style: context.textTheme.bodyMedium,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
