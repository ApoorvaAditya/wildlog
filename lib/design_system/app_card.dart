import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The card of the app: one corner radius, one padding and one outline. With
/// [onTap] it can be pressed, with a ripple only where Material has one.
class AppCard extends StatelessWidget {
  /// Creates a card around [child].
  const new({required this.child, this.onTap, super.key});

  /// What is on the card.
  final Widget child;

  /// Called on tap.
  final VoidCallback? onTap;

  /// The corner radius of every card.
  static const double radius = 16;

  @override
  Widget build(BuildContext context) => Material(
    color: context.colorScheme.surfaceContainerHigh,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(color: context.colorScheme.outlineVariant),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      splashFactory: switch (UiStyle.of(context)) {
        UiStyle.apple => NoSplash.splashFactory,
        UiStyle.material => null,
      },
      child: Padding(padding: EdgeInsets.all(context.spacing.md), child: child),
    ),
  );
}
