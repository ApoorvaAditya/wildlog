import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/stats/domain/entities/milestone.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// One milestone as a round patch: in colour once earned, faint with what
/// is left before.
class MilestoneBadge extends StatelessWidget {
  /// Creates the badge of [milestone].
  const new({required this.milestone, super.key});

  /// What to show.
  final Milestone milestone;

  /// Width and height of the patch at the normal text size.
  static const double size = 88;

  /// The name of [milestone], such as "25 parks".
  static String nameOf(AppLocalizations l10n, Milestone milestone) => switch ((
    milestone.kind,
    milestone.isEveryPark,
  )) {
    (MilestoneKind.parksVisited, true) => l10n.statsMilestoneEveryPark(
      milestone.target,
    ),
    (MilestoneKind.parksCompleted, _) => l10n.statsMilestoneEveryParkCompleted(
      milestone.target,
    ),
    (MilestoneKind.parksVisited, false) => l10n.statsMilestoneParks(
      milestone.target,
    ),
    (MilestoneKind.stamps, _) => l10n.statsMilestoneStamps(milestone.target),
    (MilestoneKind.magnets, _) => l10n.statsMilestoneMagnets(milestone.target),
    (MilestoneKind.nights, _) => l10n.statsMilestoneNights(milestone.target),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final earned = milestone.isEarned;
    final ink = earned ? colors.primary : colors.onSurfaceVariant;
    // The patch grows with the text, so a big text size still fits.
    final side = MediaQuery.textScalerOf(context).scale(size);
    final status = earned
        ? l10n.statsMilestoneEarned
        : l10n.statsMilestoneToGo(milestone.remaining);
    return Semantics(
      container: true,
      label: '${nameOf(l10n, milestone)}, $status',
      excludeSemantics: true,
      child: SizedBox(
        width: side,
        child: Column(
          children: [
            Container(
              width: side,
              height: side,
              alignment: Alignment.center,
              padding: EdgeInsets.all(context.spacing.sm),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: earned
                    ? colors.primaryContainer
                    : colors.surfaceContainerHighest,
                border: Border.all(color: ink, width: earned ? 3 : 1),
              ),
              child: Text(
                nameOf(l10n, milestone),
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelLarge?.copyWith(
                  color: earned
                      ? colors.onPrimaryContainer
                      : colors.onSurfaceVariant,
                ),
              ),
            ),
            SizedBox(height: context.spacing.xs),
            Text(
              status,
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall?.copyWith(color: ink),
            ),
          ],
        ),
      ),
    );
  }
}
