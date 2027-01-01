import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/widgets/map_insets.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/features/parks/presentation/widgets/zoomable_park_map.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A country's flat map: the main map, which zooms by pinch and double tap,
/// the insets of what lies too far away under it, and the parks that are on
/// neither as a list. Tapping a pin, an inset with one park or a row calls
/// [onParkSelected].
///
/// Screen readers get one label for the main map: the lists behind the status
/// counts are the accessible way to open its parks.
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
          padding: EdgeInsets.only(top: context.spacing.sm),
          child: MapInsets(
            insets: layout.insets,
            onParkSelected: onParkSelected,
          ),
        ),
      if (layout.offMap.isNotEmpty) ...[
        SizedBox(height: context.spacing.sm),
        GroupedSection(
          header: context.l10n.parkMapOffMap,
          children: [
            for (final (:park, :status) in layout.offMap)
              GroupedRow(
                leading: StatusMark(status: status),
                title: ParkNameText(park),
                onTap: () => onParkSelected(park),
              ),
          ],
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
    return Semantics(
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
    );
  }
}
