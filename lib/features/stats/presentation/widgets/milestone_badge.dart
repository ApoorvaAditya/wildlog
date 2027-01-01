import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/stats/domain/entities/milestone.dart';
import 'package:wildlog/features/stats/presentation/widgets/milestone_scene_painter.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// One milestone as a round patch with a picture, over its name: in colour
/// once earned, grey with what is left before. Centred in the width it is
/// given.
class MilestoneBadge extends StatelessWidget {
  /// Creates the badge of [milestone].
  const new({required this.milestone, super.key});

  /// What to show.
  final Milestone milestone;

  /// Width and height of the patch.
  static const double size = 76;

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
    (MilestoneKind.lower48Parks, _) => l10n.statsMilestoneLower48,
    (MilestoneKind.alaskaParks, _) => l10n.statsMilestoneAlaska,
    (MilestoneKind.islandParks, _) => l10n.statsMilestoneIslands,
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
    final status = earned
        ? l10n.statsMilestoneEarned
        : l10n.statsMilestoneToGo(milestone.remaining);
    return Semantics(
      container: true,
      label: '${nameOf(l10n, milestone)}, $status',
      excludeSemantics: true,
      child: Column(
        children: [
          CustomPaint(
            size: const Size.square(size),
            painter: MilestoneScenePainter(
              milestone: milestone,
              scheme: colors,
            ),
          ),
          SizedBox(height: context.spacing.sm),
          Text(
            nameOf(l10n, milestone),
            textAlign: TextAlign.center,
            style: context.textTheme.labelLarge,
          ),
          Text(
            status,
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall?.copyWith(color: ink),
          ),
        ],
      ),
    );
  }
}
