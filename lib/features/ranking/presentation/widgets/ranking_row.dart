import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// One park of the ranking tab, on its own card: the rank (if it has one),
/// the status mark, the name, state and status, and the [actions] at the end.
///
/// Deliberately not a semantic boundary of its own: a reorderable list puts
/// its "move up" and "move down" actions on the node around the row, and the
/// name and the tap have to be on that same node. Controls in [actions] make
/// nodes of their own.
class RankingRow extends StatelessWidget {
  /// Creates the row.
  const new({
    required this.park,
    required this.status,
    required this.onTap,
    required this.actions,
    this.rank,
    super.key,
  });

  /// The park.
  final Park park;

  /// The user's status of it.
  final ParkStatus status;

  /// Its place in the ranking, from 1; `null` when it is not ranked.
  final int? rank;

  /// Called on tap.
  final VoidCallback onTap;

  /// Buttons at the end of the row.
  final List<Widget> actions;

  /// Width kept for the rank, so that names line up.
  static const double rankWidth = 36;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.md,
        vertical: context.spacing.xs / 2,
      ),
      child: Material(
        color: colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                button: true,
                hint: l10n.parkOpenHint,
                child: InkWell(
                  onTap: onTap,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 60),
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                        start: context.spacing.sm,
                        top: context.spacing.sm,
                        bottom: context.spacing.sm,
                      ),
                      child: Row(
                        spacing: context.spacing.sm,
                        children: [
                          // Kept empty without a rank, so that marks and
                          // names line up.
                          ConstrainedBox(
                            constraints: const BoxConstraints(
                              minWidth: rankWidth,
                            ),
                            child: switch (rank) {
                              final int rank => Text(
                                l10n.rankingRankNumber(rank),
                                semanticsLabel: l10n.rankingRankLabel(rank),
                                textAlign: TextAlign.center,
                                style: context.textTheme.headlineSmall
                                    ?.copyWith(
                                      fontFamily: AppTheme.slabFont,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              null => null,
                            },
                          ),
                          StatusMark(status: status, size: 18),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                DefaultTextStyle.merge(
                                  style: context.textTheme.bodyLarge,
                                  child: ParkNameText(park),
                                ),
                                Text(
                                  l10n.parkListSubtitle(
                                    park.regions.items
                                        .map((r) => r.local)
                                        .join(', '),
                                    status.label(l10n),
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
            ),
            ...actions,
          ],
        ),
      ),
    );
  }
}
