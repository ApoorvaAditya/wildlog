import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// How far a sheet is pulled up.
enum SheetHeight {
  /// Only its top edge shows.
  peek,

  /// It shares the screen with what is behind it.
  half,

  /// It fills the screen.
  full,
}

/// Asks the sheet around the sender for another height. Without a sheet around
/// it, nothing happens.
class SheetHeightRequest extends Notification {
  /// Asks for [height].
  const new(this.height);

  /// The height to move to.
  final SheetHeight height;
}

/// Lets a sheet open as high as the one below it, and that one come back no
/// higher than what covered it. Goes around the navigator that holds the
/// sheets, e.g. in the `builder` of `MaterialApp`. Without it, every sheet
/// opens at its own height.
class SheetHeights extends HookWidget {
  /// Shares the height among the sheets in [child].
  const new({required this.child, super.key});

  /// Holds the navigator.
  final Widget child;

  /// The height at which the resizable sheet on top rests, without listening
  /// to it. `null` outside.
  static ValueListenable<SheetHeight>? maybeOf(BuildContext context) =>
      SharedHeight.maybeOf(context);

  @override
  Widget build(BuildContext context) =>
      SharedHeight(height: useValueNotifier(SheetHeight.half), child: child);
}

/// Hands the height of [SheetHeights] to the sheets, which change it.
class SharedHeight extends InheritedWidget {
  /// Shares [height].
  const new({required this.height, required super.child, super.key});

  /// The height.
  final ValueNotifier<SheetHeight> height;

  /// The shared height, without listening to it. `null` outside.
  static ValueNotifier<SheetHeight>? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<SharedHeight>()?.height;

  @override
  bool updateShouldNotify(SharedHeight oldWidget) => height != oldWidget.height;
}
