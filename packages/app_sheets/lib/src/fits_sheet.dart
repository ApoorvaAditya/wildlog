import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Tells the sheet around the sender how high its page is, so that it
/// comes up no higher than that. Sent by [FitsSheet].
class PageHeight extends Notification {
  /// Its page is [height] high.
  const new(this.height);

  /// The height of the page.
  final double height;
}

/// A page that may be lower than its sheet: the sheet then ends where the
/// page does. Without this around its page, a sheet has the same heights
/// whatever lies on it.
///
/// [child] has to take no more height than it needs. What scrolls in it has to
/// be as high as what it holds, as with [ScrollView.shrinkWrap].
class FitsSheet extends HookWidget {
  /// Wraps the page [child].
  const new({required this.child, super.key});

  /// The page.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final height = useRef<double>(0);
    void tell(double height) => PageHeight(height).dispatch(context);
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (notification) {
        final metrics = notification.metrics;
        final hidden = metrics.maxScrollExtent - metrics.minScrollExtent;
        // Without room for the list, what stands above it is cut off, too.
        if (metrics.axis == Axis.vertical &&
            metrics.viewportDimension > 0 &&
            hidden > 0) {
          tell(height.value + hidden);
        }
        return false;
      },
      child: _Measured(
        onLayout: (value, room) {
          height.value = value;
          // One that takes all the room there is may need more.
          if (value > room - 0.5) return;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) tell(value);
          });
        },
        child: child,
      ),
    );
  }
}

/// Calls [onLayout] with the height of [child] and the one it had room for,
/// whenever they change.
class _Measured extends SingleChildRenderObjectWidget {
  const new({required this.onLayout, required super.child});

  final void Function(double height, double room) onLayout;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderMeasured(onLayout);

  @override
  void updateRenderObject(BuildContext context, _RenderMeasured renderObject) =>
      renderObject.onLayout = onLayout;
}

class _RenderMeasured extends RenderProxyBox {
  new(this.onLayout);

  void Function(double height, double room) onLayout;
  (double, double)? _told;

  @override
  void performLayout() {
    super.performLayout();
    final now = (size.height, constraints.maxHeight);
    if (now == _told) return;
    _told = now;
    onLayout(now.$1, now.$2);
  }
}
