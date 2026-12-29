import 'dart:math';

import 'package:app_sheets/src/fits_sheet.dart';
import 'package:app_sheets/src/sheet_height.dart';
import 'package:app_sheets/src/sheet_kind.dart';
import 'package:app_sheets/src/sheet_texts.dart';
import 'package:app_sheets/src/stand_aside.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// What a page lies on: a sheet at the bottom of narrow windows, a panel
/// at the side of wide ones.
class AppSheet extends StatelessWidget {
  /// Creates the sheet.
  const new({required this.kind, required this.child, super.key});

  /// Width of the panel, with the space around it.
  static const double asideWidth = 432;

  /// Room at the top for what the sheet is dragged by. Nothing may scroll
  /// there: a cover over it would also cut off buttons that grow.
  static const double handleHeight = 20;

  /// How many pixels [SheetHeight.peek] covers.
  static const double peekHeight = 188;

  /// What it is for.
  final SheetKind kind;

  /// Content of the sheet.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isOnTop = ModalRoute.of(context)?.isCurrent ?? true;
    if (!sheetsStandAside(context)) {
      return _BottomSheet(kind: kind, isOnTop: isOnTop, child: child);
    }
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: SizedBox(
        width: asideWidth,
        height: double.infinity,
        child: SafeArea(
          minimum: const EdgeInsets.all(16),
          child: _Panel(
            child: _WhenOnTop(isOnTop: isOnTop, child: child),
          ),
        ),
      ),
    );
  }
}

/// A sheet at the bottom of the window. See [SheetKind] for how it moves.
class _BottomSheet extends HookWidget {
  const new({required this.kind, required this.isOnTop, required this.child});

  /// Part of the height that [SheetHeight.half] covers.
  static const double _halfFraction = 0.5;

  static const double _fullFraction = 0.86;

  static const double _margin = 8;

  /// Two heights closer to each other than this are one.
  static const double _sameHeight = 48;

  final SheetKind kind;

  /// Whether no other sheet covers it.
  final bool isOnTop;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final controller = useMemoized(GlassModalSheetController.new);
    final shared = SharedHeight.maybeOf(context);
    final start = useMemoized(
      () => switch ((kind, shared?.value)) {
        (PageSheet(), _) || (_, SheetHeight.full) => SheetHeight.full,
        // As high as the one below it, but high enough to read.
        (_, SheetHeight.half || SheetHeight.peek || null) => SheetHeight.half,
      },
    );
    final isPage = switch (kind) {
      PageSheet() => true,
      ResizableSheet() => false,
    };
    final height = useState(start);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final screen = MediaQuery.sizeOf(context).height;
    final page = useState<double?>(null);
    final full = min(screen * _fullFraction, page.value ?? double.infinity);
    // The height at which a low page is all in sight. It keeps the one it has,
    // so that the sheet does not count as moved.
    final raised = useRef(start);
    final stops = switch (kind) {
      PageSheet() => const [SheetHeight.full],
      ResizableSheet() when full > screen * _halfFraction + _sameHeight =>
        SheetHeight.values,
      ResizableSheet() when full > AppSheet.peekHeight + _sameHeight => [
        SheetHeight.peek,
        raised.value,
      ],
      ResizableSheet() => [raised.value],
    };
    final peek = min(AppSheet.peekHeight, full * 0.75);
    void moveTo(SheetHeight height, {bool animate = true}) =>
        controller.snapToState(
          _stateOf(stops.contains(height) ? height : stops.last),
          animate: animate && !reduceMotion,
        );
    final wasMeasured = useRef(false);
    useEffect(() {
      if (page.value == null || wasMeasured.value) return null;
      wasMeasured.value = true;
      // It is still on its way up, and must not shrink in sight.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) moveTo(height.value, animate: false);
      });
      return null;
    }, [page.value]);
    final low = min(screen * _halfFraction, full + _margin);
    final wasCovered = useRef(false);
    useEffect(() {
      if (!isOnTop) {
        wasCovered.value = true;
        return null;
      }
      if (isPage || shared == null) return null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        // It comes back no higher than the sheet that covered it, or it
        // would jump up from behind that one.
        if (wasCovered.value && height.value.index > shared.value.index) {
          moveTo(shared.value, animate: false);
        }
        shared.value = height.value;
      });
      return null;
    }, [isOnTop]);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GlassModalSheet(
          controller: controller,
          initialState: _stateOf(start),
          mode: stops.contains(SheetHeight.peek)
              ? GlassSheetMode.persistent
              : GlassSheetMode.dismissible,
          detents: {
            for (final stop in stops)
              switch (stop) {
                SheetHeight.peek => GlassSheetDetent.small,
                SheetHeight.half => GlassSheetDetent.medium,
                SheetHeight.full => GlassSheetDetent.large,
              },
          },
          // The package looks at the lower heights also when they are no stops.
          halfSize: stops.contains(SheetHeight.half)
              // Half a sheet floats above the edge of the screen.
              ? low
              : peek,
          fullSize: full,
          peekSize: peek,
          // Glass would lose touches on iOS when a native view is behind it:
          // the blur is another native view, and it goes away when the sheet
          // is full. A finger that is still down on it is never reported as
          // lifted.
          surfaceStyle: GlassSurfaceStyle.solid,
          expandedColor: Theme.of(context).colorScheme.surfaceContainerLow,
          expandedDarkColor: Theme.of(context).colorScheme.surfaceContainerLow,
          // Only its page closes it. A sheet that goes away by accident takes
          // along what the user did on it.
          dismissible: false,
          // Lets [_SheetDrags] keep a drag for the content.
          suppressInteractionOnChildren: true,
          // Its own handle speaks English to screen readers.
          showDragIndicator: false,
          onStateChanged: (state) {
            final now = switch (state) {
              // It never hides: only its page takes it away.
              GlassSheetState.hidden ||
              GlassSheetState.peek => SheetHeight.peek,
              GlassSheetState.half => SheetHeight.half,
              GlassSheetState.full => SheetHeight.full,
            };
            height.value = now;
            if (now != SheetHeight.peek) raised.value = now;
            if (!isPage && isOnTop) shared?.value = now;
          },
          child: NotificationListener<Notification>(
            onNotification: (notification) {
              switch (notification) {
                case SheetHeightRequest(:final height):
                  moveTo(height);
                case PageHeight(:final height):
                  if ((height - (page.value ?? 0)).abs() > 0.5) {
                    page.value = height;
                  }
                default:
                  return false;
              }
              return true;
            },
            // The package pulls the sheet up whenever something in it gets
            // focus. With its focus attached outside the sheet, only
            // [SheetHeightRequest] moves it.
            child: Focus(
              parentNode: FocusScope.of(context),
              canRequestFocus: false,
              skipTraversal: true,
              child: Material(
                type: MaterialType.transparency,
                child: _WhenOnTop(
                  isOnTop: isOnTop,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: _OnScreen(
                          full: full,
                          room: switch (kind) {
                            // It is never lowered, so that it can have all
                            // the room it may need from the start.
                            PageSheet() => screen * _fullFraction,
                            ResizableSheet() => null,
                          },
                          child: _SheetDrags(
                            height: height.value,
                            child: child,
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        start: 0,
                        end: 0,
                        child: switch (kind) {
                          ResizableSheet(:final texts) => _Handle(
                            texts: texts,
                            height: height.value,
                            stops: stops,
                            onChanged: moveTo,
                          ),
                          PageSheet() => const _Grabber(),
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  static GlassSheetState _stateOf(SheetHeight height) => switch (height) {
    SheetHeight.peek => GlassSheetState.peek,
    SheetHeight.half => GlassSheetState.half,
    SheetHeight.full => GlassSheetState.full,
  };
}

/// Decides whether a drag on [child] scrolls or moves the sheet, where the
/// package decides otherwise:
///
/// - Once a list is scrolled, a drag that starts on it stays with the list. The
///   package lets it lower the sheet as soon as the list is back at its top,
///   and lowers a half sheet at once.
/// - A drag next to the list moves the sheet, scrolled or not.
class _SheetDrags extends HookWidget {
  const new({required this.height, required this.child});

  /// How far a finger moves before the package decides.
  static const double _undecided = 10;

  final SheetHeight height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final list = useRef<ScrollableState?>(null);
    final drag = useRef<_Drag?>(null);
    return NotificationListener<OverscrollNotification>(
      // The package starts to move the sheet when it hears of one.
      onNotification: (_) => drag.value?.isKept ?? false,
      child: NotificationListener<ScrollMetricsNotification>(
        onNotification: (notification) {
          if (notification.metrics.axis == Axis.vertical) {
            list.value = Scrollable.maybeOf(notification.context);
          }
          return false;
        },
        child: Listener(
          onPointerDown: (event) {
            final scrollable = list.value;
            if (scrollable == null || !scrollable.mounted) return;
            final isOnList = switch (scrollable.context.findRenderObject()) {
              final RenderBox box => box.size.contains(
                box.globalToLocal(event.position),
              ),
              _ => false,
            };
            drag.value = isOnList ? (start: event, isKept: false) : null;
            // What the package last heard of the list says who gets the drag.
            // Next to the list there is nothing to scroll.
            ScrollMetricsNotification(
              metrics: isOnList
                  ? scrollable.position.copyWith()
                  : scrollable.position.copyWith(
                      minScrollExtent: 0,
                      maxScrollExtent: 0,
                      pixels: 0,
                    ),
              context: scrollable.context,
            ).dispatch(context);
          },
          onPointerMove: (event) {
            final now = drag.value;
            final position = list.value?.position;
            if (now == null || position == null) return;
            final moved = event.position - now.start.position;
            final isKept =
                now.isKept ||
                position.pixels > position.minScrollExtent &&
                    moved.dy.abs() > _undecided &&
                    moved.dy.abs() > moved.dx.abs() &&
                    (height == SheetHeight.full || moved.dy > 0);
            if (!isKept) return;
            drag.value = (start: now.start, isKept: true);
            InteractionNotification(now.start).dispatch(context);
          },
          child: child,
        ),
      ),
    );
  }
}

/// A finger that went down on a list, and whether the list keeps its drag.
typedef _Drag = ({PointerDownEvent start, bool isKept});

/// Takes [child] away from the keyboard and from screen readers while another
/// sheet covers it.
class _WhenOnTop extends StatelessWidget {
  const new({required this.isOnTop, required this.child});

  final bool isOnTop;
  final Widget child;

  @override
  Widget build(BuildContext context) => ExcludeFocus(
    excluding: !isOnTop,
    child: ExcludeSemantics(excluding: !isOnTop, child: child),
  );
}

/// When full, the sheet sinks below the edge of the screen to hide its lower
/// corners. This keeps [child] above that edge, and equally wide.
class _OnScreen extends StatelessWidget {
  const new({required this.full, required this.room, required this.child});

  /// How much of a full sheet is above the edge.
  final double full;

  /// How high [child] may be. `null` for as high as the sheet is now.
  final double? room;

  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Padding(
      padding: EdgeInsets.only(bottom: max(0, constraints.maxHeight - full)),
      child: OverflowBox(
        alignment: Alignment.topCenter,
        minWidth: 0,
        minHeight: 0,
        maxHeight: room,
        child: SizedBox(
          // The sheet gets wider when it is full. Its text must not wrap
          // in other places because of that.
          width: MediaQuery.sizeOf(context).width - 2 * _BottomSheet._margin,
          child: child,
        ),
      ),
    ),
  );
}

/// Lets screen readers and the keyboard change the height of the sheet, as a
/// control with a value that can be raised and lowered.
class _Handle extends StatelessWidget {
  const new({
    required this.texts,
    required this.height,
    required this.stops,
    required this.onChanged,
  });

  final SheetTexts texts;
  final SheetHeight height;

  /// The heights it can have, from low to high.
  final List<SheetHeight> stops;
  final ValueChanged<SheetHeight> onChanged;

  @override
  Widget build(BuildContext context) {
    String labelOf(SheetHeight height) => switch (height) {
      SheetHeight.peek => texts.peek,
      SheetHeight.half => texts.half,
      SheetHeight.full => texts.full,
    };
    final higher = stops.where((stop) => stop.index > height.index).firstOrNull;
    final lower = stops.where((stop) => stop.index < height.index).lastOrNull;
    return Semantics(
      container: true,
      label: texts.handle,
      value: labelOf(height),
      increasedValue: higher == null ? null : labelOf(higher),
      decreasedValue: lower == null ? null : labelOf(lower),
      onIncrease: higher == null ? null : () => onChanged(higher),
      onDecrease: lower == null ? null : () => onChanged(lower),
      child: CallbackShortcuts(
        bindings: {
          if (higher != null)
            const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
                onChanged(higher),
          if (lower != null)
            const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
                onChanged(lower),
        },
        child: Focus(
          child: Builder(
            builder: (context) =>
                _Grabber(isFocused: Focus.of(context).hasPrimaryFocus),
          ),
        ),
      ),
    );
  }
}

/// Shows that the sheet can be dragged.
class _Grabber extends StatelessWidget {
  const new({this.isFocused = false});

  final bool isFocused;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: SizedBox(
      height: AppSheet.handleHeight,
      child: Center(
        child: DecoratedBox(
          decoration: ShapeDecoration(
            shape: const StadiumBorder(),
            color: isFocused
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outline,
          ),
          child: const SizedBox(width: 36, height: 5),
        ),
      ),
    ),
  );
}

/// An opaque panel with [child] on it, like a [_BottomSheet] that does not
/// move.
class _Panel extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surfaceContainerLow,
    shape: const RoundedSuperellipseBorder(
      borderRadius: BorderRadius.all(Radius.circular(28)),
    ),
    clipBehavior: Clip.antiAlias,
    child: child,
  );
}
