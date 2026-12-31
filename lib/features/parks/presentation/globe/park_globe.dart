import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/globe/apple_park_globe.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe_layout.dart';
import 'package:wildlog/features/parks/presentation/globe/web_park_globe.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

/// The parks of an overview on a globe at night: Apple's own globe on iOS
/// and macOS, a similar one elsewhere. Every park, territories included,
/// lies where it is. Tapping a park's dot calls [onParkSelected].
///
/// Screen readers get one summary label: the list view is the accessible way
/// to open a park.
class ParkGlobe extends HookWidget {
  /// Creates the globe of [overview].
  const new({required this.overview, required this.onParkSelected, super.key});

  /// What to show.
  final ParkOverview overview;

  /// Called with the park the user tapped.
  final ValueChanged<Park> onParkSelected;

  @override
  Widget build(BuildContext context) {
    final layout = useMemoized(() => ParkGlobeLayout.of(overview), [overview]);
    // The globe is always at night, whatever the app's theme.
    final night = useMemoized(() => AppTheme.dark().colorScheme);
    return Semantics(
      container: true,
      label: context.l10n.parkGlobeSemanticLabel,
      excludeSemantics: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: switch (UiStyle.of(context)) {
          UiStyle.apple => AppleParkGlobe(
            layout: layout,
            night: night,
            onParkSelected: onParkSelected,
          ),
          UiStyle.material => WebParkGlobe(
            layout: layout,
            night: night,
            onParkSelected: onParkSelected,
          ),
        },
      ),
    );
  }
}
