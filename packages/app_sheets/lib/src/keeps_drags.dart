import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart'
    show InteractionNotification;

/// Keeps all drags on [child] from the sheet it lies on, for controls that
/// turn or slide by themselves.
///
/// A sheet that is not full still swells a little under the finger, as it does
/// under every touch.
class KeepsDrags extends HookWidget {
  /// Wraps the control [child].
  const new({required this.child, super.key});

  /// The control.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final start = useRef<PointerDownEvent?>(null);
    return Listener(
      onPointerDown: (event) => start.value = event,
      // The package forgets at once what it hears when a finger goes down.
      onPointerMove: (_) {
        if (start.value case final PointerDownEvent event) {
          InteractionNotification(event).dispatch(context);
        }
      },
      child: NotificationListener<Notification>(
        // The sheet would take the control for a list it has to work with.
        onNotification: (notification) =>
            notification is ScrollNotification ||
            notification is ScrollMetricsNotification,
        child: child,
      ),
    );
  }
}
