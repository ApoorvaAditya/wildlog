import 'package:app_core/app_core.dart';
import 'package:app_responsive/src/window_class.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'adaptive_navigation.freezed.dart';

/// One place the user can go: a non-blank [label] (at most 30 characters, so
/// it fits under an icon) and its icons. The label is what screen readers say.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class NavDestination with _$NavDestination {
  const new _();

  const factory _internal(String label, IconData icon, IconData selectedIcon) =
      _NavDestination;

  /// Longest allowed label.
  static const int maxLabelLength = 30;

  /// Validates [label] (trimmed). [selectedIcon] defaults to [icon].
  static Either<ValueFailure<String>, NavDestination> create({
    required String label,
    required IconData icon,
    IconData? selectedIcon,
  }) {
    final trimmed = label.trim();
    return switch (trimmed.length) {
      0 => left(ValueFailure.invalidFormat(failedValue: label)),
      > maxLabelLength => left(
        ValueFailure.aboveMaximum(failedValue: label, max: '$maxLabelLength'),
      ),
      _ => right(NavDestination._internal(trimmed, icon, selectedIcon ?? icon)),
    };
  }
}

/// The destinations of a navigation: 2 to 6, with distinct labels. One
/// destination needs no navigation, and more than six do not fit a bar.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class NavDestinations with _$NavDestinations {
  const new _();

  const factory _internal(List<NavDestination> items) = _NavDestinations;

  /// Fewest destinations.
  static const int min = 2;

  /// Most destinations.
  static const int max = 6;

  /// Validates the count and that labels are distinct.
  static Either<ValueFailure<int>, NavDestinations> create(
    List<NavDestination> items,
  ) {
    if (items.length < min) {
      return left(
        ValueFailure.belowMinimum(failedValue: items.length, min: min),
      );
    }
    if (items.length > max) {
      return left(
        ValueFailure.aboveMaximum(failedValue: items.length, max: max),
      );
    }
    if (items.map((d) => d.label).toSet().length != items.length) {
      return left(ValueFailure.invalidFormat(failedValue: items.length));
    }
    return right(NavDestinations._internal(List.unmodifiable(items)));
  }

  /// How many destinations there are.
  int get length => items.length;
}

/// Navigation that fits the window: a bottom bar on narrow windows, a rail
/// beside the body on medium ones, and an extended rail (icons with labels)
/// on expanded and larger ones.
///
/// [body] is the current screen. [selectedIndex] is clamped into range, so a
/// stale index cannot select a destination that does not exist.
class AdaptiveNavigation extends StatelessWidget {
  /// Creates the navigation around [body].
  const new({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.body,
    super.key,
  });

  /// Where the user can go.
  final NavDestinations destinations;

  /// The current destination.
  final int selectedIndex;

  /// Called with the index of the destination the user picked.
  final ValueChanged<int> onSelected;

  /// The current screen.
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final index = selectedIndex.clamp(0, destinations.length - 1);
    return ResponsiveBuilder(
      builder: (context, windowClass) => switch (windowClass.width) {
        WindowWidthClass.compact => Column(
          children: [
            Expanded(child: body),
            NavigationBar(
              selectedIndex: index,
              onDestinationSelected: onSelected,
              destinations: [
                for (final d in destinations.items)
                  NavigationDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: d.label,
                  ),
              ],
            ),
          ],
        ),
        WindowWidthClass.medium => _railed(index, extended: false),
        WindowWidthClass.expanded ||
        WindowWidthClass.large ||
        WindowWidthClass.extraLarge => _railed(index, extended: true),
      },
    );
  }

  Widget _railed(int index, {required bool extended}) => Row(
    children: [
      NavigationRail(
        selectedIndex: index,
        onDestinationSelected: onSelected,
        extended: extended,
        labelType: extended
            ? NavigationRailLabelType.none
            : NavigationRailLabelType.all,
        destinations: [
          for (final d in destinations.items)
            NavigationRailDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: Text(d.label),
            ),
        ],
      ),
      const VerticalDivider(width: 1),
      Expanded(child: body),
    ],
  );
}
