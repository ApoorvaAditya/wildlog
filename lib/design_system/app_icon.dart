import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/ui_style.dart';

/// An icon in every vocabulary: a Material glyph, a Cupertino glyph for what
/// Flutter draws on Apple platforms, and an SF Symbol for native controls.
///
/// Adaptive widgets only accept [AppIcon]s, so an icon that would be missing
/// on one platform cannot be passed. Add new icons to [AppIcons].
@immutable
final class AppIcon {
  const new _({
    required this.material,
    required this.cupertino,
    required this.sfSymbol,
  });

  /// Glyph used by Material widgets.
  final IconData material;

  /// Glyph that looks like Apple's.
  final IconData cupertino;

  /// SF Symbol name used by native Apple controls
  /// (see Apple's SF Symbols app for names).
  final String sfSymbol;

  /// The glyph for what Flutter draws on this platform.
  IconData of(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => cupertino,
    UiStyle.material => material,
  };
}

/// Every icon the app uses.
abstract final class AppIcons {
  /// Increase / add.
  static const AppIcon add = AppIcon._(
    material: Icons.add,
    cupertino: CupertinoIcons.add,
    sfSymbol: 'plus',
  );

  /// Decrease / remove.
  static const AppIcon remove = AppIcon._(
    material: Icons.remove,
    cupertino: CupertinoIcons.minus,
    sfSymbol: 'minus',
  );

  /// Send something to someone.
  static const AppIcon share = AppIcon._(
    material: Icons.share_outlined,
    cupertino: CupertinoIcons.share,
    sfSymbol: 'square.and.arrow.up',
  );

  /// Settings.
  static const AppIcon settings = AppIcon._(
    material: Icons.settings_outlined,
    cupertino: CupertinoIcons.gear,
    sfSymbol: 'gearshape',
  );

  /// The map of parks.
  static const AppIcon map = AppIcon._(
    material: Icons.map_outlined,
    cupertino: CupertinoIcons.map,
    sfSymbol: 'map',
  );

  /// The user's ranking of parks.
  static const AppIcon ranking = AppIcon._(
    material: Icons.format_list_numbered,
    cupertino: CupertinoIcons.list_number,
    sfSymbol: 'list.number',
  );

  /// The calendar of visits.
  static const AppIcon calendar = AppIcon._(
    material: Icons.calendar_month_outlined,
    cupertino: CupertinoIcons.calendar,
    sfSymbol: 'calendar',
  );

  /// Grab a row to drag it.
  static const AppIcon dragHandle = AppIcon._(
    material: Icons.drag_handle,
    cupertino: CupertinoIcons.line_horizontal_3,
    sfSymbol: 'line.3.horizontal',
  );

  /// What is shown cannot be changed.
  static const AppIcon locked = AppIcon._(
    material: Icons.lock_outline,
    cupertino: CupertinoIcons.lock,
    sfSymbol: 'lock',
  );

  /// What is shown can be changed.
  static const AppIcon unlocked = AppIcon._(
    material: Icons.lock_open,
    cupertino: CupertinoIcons.lock_open,
    sfSymbol: 'lock.open',
  );

  /// Stats and totals.
  static const AppIcon stats = AppIcon._(
    material: Icons.insights_outlined,
    cupertino: CupertinoIcons.chart_bar,
    sfSymbol: 'chart.bar',
  );

  /// The option that is on.
  static const AppIcon check = AppIcon._(
    material: Icons.check,
    cupertino: CupertinoIcons.checkmark_alt,
    sfSymbol: 'checkmark',
  );

  /// Put away what came up.
  static const AppIcon close = AppIcon._(
    material: Icons.close,
    cupertino: CupertinoIcons.xmark,
    sfSymbol: 'xmark',
  );

  /// Look for something.
  static const AppIcon search = AppIcon._(
    material: Icons.search,
    cupertino: CupertinoIcons.search,
    sfSymbol: 'magnifyingglass',
  );

  /// Something went wrong.
  static const AppIcon error = AppIcon._(
    material: Icons.error_outline,
    cupertino: CupertinoIcons.exclamationmark_circle,
    sfSymbol: 'exclamationmark.circle',
  );

  /// Opens something. Points the way the text runs.
  static const AppIcon chevron = AppIcon._(
    material: Icons.chevron_right,
    cupertino: CupertinoIcons.chevron_forward,
    sfSymbol: 'chevron.forward',
  );

  /// Something done on a visit.
  static const AppIcon activity = AppIcon._(
    material: Icons.hiking,
    cupertino: Icons.hiking,
    sfSymbol: 'figure.hiking',
  );

  /// Choose from a list.
  static const AppIcon choose = AppIcon._(
    material: Icons.unfold_more,
    cupertino: CupertinoIcons.chevron_up_chevron_down,
    sfSymbol: 'chevron.up.chevron.down',
  );

  /// Fold what was opened.
  static const AppIcon fold = AppIcon._(
    material: Icons.expand_less,
    cupertino: CupertinoIcons.chevron_up,
    sfSymbol: 'chevron.up',
  );
}
