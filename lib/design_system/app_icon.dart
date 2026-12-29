import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/ui_style.dart';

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

  /// A list of posts.
  static const AppIcon posts = AppIcon._(
    material: Icons.article_outlined,
    cupertino: CupertinoIcons.list_bullet,
    sfSymbol: 'list.bullet',
  );

  /// Settings.
  static const AppIcon settings = AppIcon._(
    material: Icons.settings_outlined,
    cupertino: CupertinoIcons.gear,
    sfSymbol: 'gearshape',
  );

  /// The option that is on.
  static const AppIcon check = AppIcon._(
    material: Icons.check,
    cupertino: CupertinoIcons.checkmark_alt,
    sfSymbol: 'checkmark',
  );

  /// Choose from a list.
  static const AppIcon choose = AppIcon._(
    material: Icons.unfold_more,
    cupertino: CupertinoIcons.chevron_up_chevron_down,
    sfSymbol: 'chevron.up.chevron.down',
  );
}
