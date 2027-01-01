import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/widgets/map_insets.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map_painter.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The user's parks as a picture to share: the app's name, how many parks
/// they have been to and the country's flat map, insets included, with every
/// park in its status. Parks off the map, or every park when the country has
/// no flat map, are listed below it with their marks.
class MapPoster extends StatelessWidget {
  /// Creates the poster of [overview].
  const new({required this.overview, super.key});

  /// The parks and statuses.
  final ParkOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final layout = CountryMap.of(overview.catalog.country)
        .map((map) => ParkMapLayout.of(overview, map));
    final listed = layout.match(
      () => [
        for (final park in overview.catalog.parks.items)
          (park: park, status: overview.statusOf(park)),
      ],
      (layout) => layout.offMap,
    );
    return ColoredBox(
      color: colors.surface,
      child: Padding(
        padding: EdgeInsets.all(context.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.appTitle,
              style: context.textTheme.titleMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            Text(
              l10n.statsPosterParksVisited(
                overview.visitedCount,
                overview.totalCount,
              ),
              style: context.textTheme.headlineMedium?.copyWith(
                color: colors.primary,
              ),
            ),
            if (layout case Some(value: final layout)) ...[
              SizedBox(height: context.spacing.sm),
              AspectRatio(
                aspectRatio: layout.main.area.size.aspectRatio,
                child: ClipRect(
                  child: CustomPaint(
                    painter: ContourPainter(color: colors.onSurface),
                    foregroundPainter: ParkMapPainter(
                      layout: layout.main,
                      colors: colors,
                    ),
                  ),
                ),
              ),
              if (layout.insets.isNotEmpty) ...[
                SizedBox(height: context.spacing.sm),
                MapInsets(insets: layout.insets),
              ],
            ],
            if (listed.isNotEmpty) ...[
              SizedBox(height: context.spacing.sm),
              Wrap(
                spacing: context.spacing.md,
                runSpacing: context.spacing.xs,
                children: [
                  for (final (:park, :status) in listed)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        StatusMark(status: status),
                        SizedBox(width: context.spacing.xs),
                        Flexible(child: ParkNameText(park)),
                      ],
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
