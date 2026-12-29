import 'package:app_responsive/src/window_class.dart';
import 'package:flutter/widgets.dart';

/// Picks a layout by window width. [compact] is **required**, so there is no
/// size without a layout; each larger class uses its own builder if given,
/// otherwise the nearest smaller one (an app that only has `compact` and
/// `expanded` shows `compact` on medium windows and `expanded` on large ones).
class ResponsiveLayout extends StatelessWidget {
  /// Creates the layout.
  const new({
    required this.compact,
    this.medium,
    this.expanded,
    this.large,
    this.extraLarge,
    super.key,
  });

  /// The layout for narrow windows, and the fallback for every other size.
  final WidgetBuilder compact;

  /// The layout for medium windows (600 to 839).
  final WidgetBuilder? medium;

  /// The layout for expanded windows (840 to 1199).
  final WidgetBuilder? expanded;

  /// The layout for large windows (1200 to 1599).
  final WidgetBuilder? large;

  /// The layout for extra large windows (1600 and up).
  final WidgetBuilder? extraLarge;

  /// The builder used for [width]: its own, or the nearest smaller one.
  WidgetBuilder builderFor(WindowWidthClass width) => switch (width) {
    WindowWidthClass.extraLarge =>
      extraLarge ?? builderFor(WindowWidthClass.large),
    WindowWidthClass.large => large ?? builderFor(WindowWidthClass.expanded),
    WindowWidthClass.expanded =>
      expanded ?? builderFor(WindowWidthClass.medium),
    WindowWidthClass.medium => medium ?? compact,
    WindowWidthClass.compact => compact,
  };

  @override
  Widget build(BuildContext context) => ResponsiveBuilder(
    builder: (context, windowClass) => builderFor(windowClass.width)(context),
  );
}
