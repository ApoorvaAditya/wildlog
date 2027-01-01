import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/widgets/map_insets.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/features/parks/presentation/widgets/zoomable_park_map.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A country's flat map: the main map, which zooms, the insets of what lies
/// too far away under it, and the parks that are on neither as chips.
/// Tapping a pin, an inset with one park or a chip calls [onParkSelected].
///
/// Screen readers get one label for the main map: the ranking is the
/// accessible way to open its parks.
class ParkMap extends StatelessWidget {
  /// Creates the map of [layout].
  const new({required this.layout, required this.onParkSelected, super.key});

  /// What to draw.
  final ParkMapLayout layout;

  /// Called with the park the user tapped.
  final ValueChanged<Park> onParkSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _MainMap(layout: layout, onParkSelected: onParkSelected),
      if (layout.insets.isNotEmpty)
        Padding(
          padding: EdgeInsets.fromLTRB(
            context.spacing.md,
            context.spacing.sm,
            context.spacing.md,
            0,
          ),
          child: MapInsets(
            insets: layout.insets,
            onParkSelected: onParkSelected,
          ),
        ),
      if (layout.offMap.isNotEmpty) ...[
        SizedBox(height: context.spacing.sm),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(
                  context.l10n.parkMapOffMap,
                  style: context.textTheme.titleSmall,
                ),
              ),
              SizedBox(height: context.spacing.xs),
              Wrap(
                spacing: context.spacing.sm,
                runSpacing: context.spacing.xs,
                children: [
                  for (final (:park, :status) in layout.offMap)
                    ActionChip(
                      avatar: StatusMark(status: status),
                      label: ParkNameText(park),
                      onPressed: () => onParkSelected(park),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    ],
  );
}

class _MainMap extends HookWidget {
  const new({required this.layout, required this.onParkSelected});

  final ParkMapLayout layout;
  final ValueChanged<Park> onParkSelected;

  @override
  Widget build(BuildContext context) {
    final zoom = useMapZoom();
    return Stack(
      children: [
        Semantics(
          container: true,
          label: context.l10n.parkMapSemanticLabel,
          excludeSemantics: true,
          child: AspectRatio(
            aspectRatio: layout.main.area.size.aspectRatio,
            child: ZoomableParkMap(
              layout: layout.main,
              zoom: zoom,
              onParkSelected: onParkSelected,
            ),
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: layout.map.freeCorner,
            child: _ZoomButtons(zoom: zoom),
          ),
        ),
      ],
    );
  }
}

class _ZoomButtons extends HookWidget {
  const new({required this.zoom});

  final MapZoom zoom;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final camera = zoom.camera;
    final canZoomIn = useListenableSelector(
      camera,
      () => camera.value.canZoomIn,
    );
    final isZoomed = useListenableSelector(camera, () => camera.value.isZoomed);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.xs),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AdaptiveIconButton(
            icon: AppIcons.zoomOut,
            label: l10n.parkMapZoomOut,
            onPressed: isZoomed ? zoom.zoomOut : null,
          ),
          AdaptiveIconButton(
            icon: AppIcons.zoomIn,
            label: l10n.parkMapZoomIn,
            onPressed: canZoomIn ? zoom.zoomIn : null,
          ),
        ],
      ),
    );
  }
}
