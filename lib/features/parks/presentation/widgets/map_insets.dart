import 'package:flutter/semantics.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map_painter.dart';
import 'package:wildlog/features/parks/presentation/widgets/zoomable_park_map.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The small maps of the places the main map leaves out, each on a card with
/// its name and how many of its parks the user has been to.
///
/// A card with one park is a button that opens it. On a card with more, the
/// pins open them, and the map zooms.
class MapInsets extends StatelessWidget {
  /// Creates the cards of [insets]. Without [onParkSelected] they are a
  /// picture, with nothing to tap.
  const new({required this.insets, this.onParkSelected, super.key});

  /// What to draw.
  final List<InsetLayout> insets;

  /// Called with the park the user tapped.
  final ValueChanged<Park>? onParkSelected;

  /// The least room a card needs, at the normal text size.
  static const double _minCardWidth = 130;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final room =
          constraints.maxWidth /
          MediaQuery.textScalerOf(context).scale(_minCardWidth);
      // Not three, which would leave the fourth card alone.
      final columns = switch (room) {
        >= 4 => 4,
        >= 2 => 2,
        _ => 1,
      };
      // Every row as high as the highest, so that the cards are all alike,
      // also when one name takes two lines.
      return IntrinsicHeight(
        child: Column(
          spacing: context.spacing.sm,
          children: [
            for (var first = 0; first < insets.length; first += columns)
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: context.spacing.sm,
                  children: [
                    for (var i = first; i < first + columns; i++)
                      Expanded(
                        child: i < insets.length
                            ? _InsetCard(
                                inset: insets[i],
                                onParkSelected: onParkSelected,
                              )
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              ),
          ],
        ),
      );
    },
  );
}

class _InsetCard extends HookWidget {
  const new({required this.inset, required this.onParkSelected});

  final InsetLayout inset;
  final ValueChanged<Park>? onParkSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final zoom = useMapZoom();
    final (:inset, :layout) = this.inset;
    final name = inset.name(l10n);
    final visited = layout.visitedCount;
    final total = layout.placed.length;
    final share = visited / total;
    final select = onParkSelected;
    final open = select == null
        ? const <({Park park, VoidCallback call})>[]
        : [
            for (final pin in layout.placed)
              (park: pin.park, call: () => select(pin.park)),
          ];
    final onlyPark = open.length == 1 ? open.first.call : null;
    final canZoom = select != null && open.length > 1;

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.parkMapRegionLabel(name, visited, total, share),
      button: onlyPark != null,
      hint: onlyPark == null ? null : l10n.parkOpenHint,
      onTap: onlyPark,
      // What tapping the pins does.
      customSemanticsActions: {
        if (canZoom)
          for (final (:park, :call) in open)
            CustomSemanticsAction(label: l10n.parkMapOpenPark(park.name.value)):
                call,
      },
      child: Material(
        color: context.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: context.colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onlyPark,
          excludeFromSemantics: true,
          child: Padding(
            padding: EdgeInsets.all(context.spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: context.spacing.xs,
              children: [
                ExcludeSemantics(
                  child: Text(
                    name,
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium,
                  ),
                ),
                const Spacer(),
                ExcludeSemantics(
                  child: AspectRatio(
                    aspectRatio: layout.area.size.aspectRatio,
                    child: canZoom
                        ? ZoomableParkMap(
                            layout: layout,
                            zoom: zoom,
                            onParkSelected: select,
                          )
                        : CustomPaint(
                            painter: ParkMapPainter(
                              layout: layout,
                              colors: context.colorScheme,
                            ),
                          ),
                  ),
                ),
                ExcludeSemantics(
                  child: Text(
                    l10n.parkMapRegionVisited(visited, total, share),
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
