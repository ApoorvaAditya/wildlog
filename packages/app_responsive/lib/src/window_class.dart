import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'window_class.freezed.dart';

/// Material 3 window width classes, measured in logical pixels of the space a
/// widget is given (not the whole screen), so split-screen, free-form windows
/// and nested panes are classified correctly.
enum WindowWidthClass {
  /// Under 600: most phones in portrait.
  compact,

  /// 600 to 839: small tablets, large phones in landscape, unfolded
  /// foldables in portrait.
  medium,

  /// 840 to 1199: tablets in landscape, small windows on desktop.
  expanded,

  /// 1200 to 1599: large tablets and desktop windows.
  large,

  /// 1600 and wider: very large desktop windows.
  extraLarge;

  /// The class of [width]. Any width that is not a finite number of at least
  /// 600 (NaN, negative, tiny) is [compact]: the safest layout always fits.
  static WindowWidthClass of(double width) => switch (width) {
    >= 1600 => extraLarge,
    >= 1200 => large,
    >= 840 => expanded,
    >= 600 => medium,
    _ => compact,
  };
}

/// Material 3 window height classes.
enum WindowHeightClass {
  /// Under 480: phones in landscape.
  compact,

  /// 480 to 899: most tablets and phones in portrait.
  medium,

  /// 900 and taller.
  expanded;

  /// The class of [height]; a non-finite or small height is [compact].
  static WindowHeightClass of(double height) => switch (height) {
    >= 900 => expanded,
    >= 480 => medium,
    _ => compact,
  };
}

/// The size class of the space a widget is laid out in.
@freezed
abstract class WindowClass with _$WindowClass {
  /// Creates a class from its two parts.
  const factory({
    required WindowWidthClass width,
    required WindowHeightClass height,
  }) = _WindowClass;

  /// The class of [size].
  factory ofSize(Size size) => WindowClass(
    width: WindowWidthClass.of(size.width),
    height: WindowHeightClass.of(size.height),
  );
}

/// Builds from the size class of the space it is given, and rebuilds when
/// that space (or its class) changes. Unbounded space falls back to the
/// screen size.
class ResponsiveBuilder extends StatelessWidget {
  /// Creates the builder.
  const new({required this.builder, super.key});

  /// Builds the child for the current class.
  final Widget Function(BuildContext context, WindowClass windowClass) builder;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return LayoutBuilder(
      builder: (context, constraints) => builder(
        context,
        WindowClass.ofSize(
          Size(
            constraints.hasBoundedWidth ? constraints.maxWidth : screen.width,
            constraints.hasBoundedHeight
                ? constraints.maxHeight
                : screen.height,
          ),
        ),
      ),
    );
  }
}
