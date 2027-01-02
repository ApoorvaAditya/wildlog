import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/features/ranking/domain/entities/ranked_park.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// One park of the ranking tab, on its own card: the rank (if it has one),
/// the status mark, the name, what the user did there, and the drag handle
/// (if it can be moved).
///
/// Deliberately not a semantic boundary of its own: a reorderable list puts
/// its "move up" and "move down" actions on the node around the row, and the
/// name and the tap have to be on that same node.
class RankingRow extends StatelessWidget {
  /// Creates the row.
  const new({
    required this.entry,
    required this.status,
    required this.onTap,
    this.rank,
    this.dragIndex,
    super.key,
  });

  /// The park, its visits and days.
  final RankedPark entry;

  /// The user's status of it.
  final ParkStatus status;

  /// Its place in the ranking, from 1; `null` when it is not ranked.
  final int? rank;

  /// Its place in the reorderable list; `null` when it cannot be moved.
  final int? dragIndex;

  /// Called on tap.
  final VoidCallback onTap;

  /// Width kept for the rank at the normal text size, so that names line up.
  static const double rankWidth = 32;

  /// Width and height of the drag handle.
  static const double handleSize = 48;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final park = entry.park;
    final regions = park.regions.items.map((r) => r.local).join(', ');
    final statusLabel = status.label(l10n);
    final detail = entry.visitCount == 0
        ? l10n.parkListSubtitle(regions, statusLabel)
        : l10n.rankingRowVisits(regions, entry.visitCount, entry.dayCount);
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.sm),
      child: Material(
        color: colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                button: true,
                hint: l10n.parkOpenHint,
                child: InkWell(
                  onTap: onTap,
                  child: Padding(
                    // Less at the start and none before a handle: the rank
                    // and the handle are centred in boxes that bring their
                    // own room.
                    padding: EdgeInsetsDirectional.fromSTEB(
                      context.spacing.sm,
                      context.spacing.md,
                      dragIndex == null ? context.spacing.md : 0,
                      context.spacing.md,
                    ),
                    child: Row(
                      spacing: context.spacing.sm,
                      children: [
                        if (rank case final int rank)
                          SizedBox(
                            width: MediaQuery.textScalerOf(context)
                                .scale(rankWidth),
                            child: Text(
                              l10n.rankingRankNumber(rank),
                              semanticsLabel: l10n.rankingRankLabel(rank),
                              textAlign: TextAlign.center,
                              style: context.textTheme.headlineSmall?.copyWith(
                                fontFamily: AppTheme.slabFont,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        StatusMark(status: status, size: 18),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: context.spacing.xs,
                            children: [
                              DefaultTextStyle.merge(
                                style: context.textTheme.bodyLarge,
                                child: ParkNameText(park),
                              ),
                              Text(
                                detail,
                                // The mark is the only other sign of the
                                // status, and screen readers skip it.
                                semanticsLabel: entry.visitCount == 0
                                    ? null
                                    : l10n.parkListSubtitle(
                                        detail,
                                        statusLabel,
                                      ),
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Screen readers move the row with the list's own actions.
            if (dragIndex case final int index)
              ExcludeSemantics(
                child: ReorderableDragStartListener(
                  index: index,
                  child: MouseRegion(
                    cursor: SystemMouseCursors.grab,
                    // Opaque, so that the whole square can be grabbed.
                    child: ColoredBox(
                      color: colors.surfaceContainerHigh,
                      child: SizedBox.square(
                        dimension: handleSize,
                        child: Icon(
                          AppIcons.dragHandle.of(context),
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
