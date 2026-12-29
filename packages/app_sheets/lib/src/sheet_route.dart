import 'package:app_sheets/src/sheet.dart';
import 'package:app_sheets/src/sheet_kind.dart';
import 'package:app_sheets/src/stand_aside.dart';
import 'package:material_ui/material_ui.dart';

/// A page on a sheet that comes up over the one before, for a `Navigator` or a
/// router.
class SheetPage<T> extends Page<T> {
  /// Creates the page.
  const new({
    required this.kind,
    required this.child,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
  });

  /// What it is for.
  final SheetKind kind;

  /// What lies on the sheet.
  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) => SheetRoute(this);
}

/// Brings up a [SheetPage].
///
/// Sheets keep all they hold while others cover them, but get out of sight.
/// Only a button on their page closes them, and what the platform has for going
/// back. A swipe or a tap next to them does not. Nothing lies between a
/// [ResizableSheet] and what is behind it, so that can still be touched.
class SheetRoute<T> extends PageRoute<T> {
  /// Creates the route.
  new(SheetPage<T> page) : super(settings: page);

  /// How long a sheet takes to come or go.
  static const Duration duration = Duration(milliseconds: 420);

  // The curve of Apple's sheets.
  static const Curve _curve = Cubic(0.32, 0.72, 0, 1);

  SheetPage<T>? get _page => switch (settings) {
    final SheetPage<T> page => page,
    _ => null,
  };

  /// How far a [ResizableSheet] has come up over this one, also when a
  /// [PageSheet] lies between them.
  final ProxyAnimation _covered = ProxyAnimation();

  @override
  void didChangeNext(Route<dynamic>? nextRoute) {
    super.didChangeNext(nextRoute);
    _follow(nextRoute);
  }

  @override
  void didPopNext(Route<dynamic> nextRoute) {
    super.didPopNext(nextRoute);
    _follow(null);
  }

  void _follow(Route<dynamic>? next) => _covered.parent = switch (next) {
    SheetRoute(_page: SheetPage(kind: PageSheet()), :final _covered) =>
      _covered,
    _ => secondaryAnimation,
  };

  @override
  bool get opaque => false;

  @override
  bool get maintainState => true;

  @override
  bool get barrierDismissible => true;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  Duration get transitionDuration => duration;

  /// Whether the sheet below has to get out of sight: a lower sheet on top
  /// would leave it visible. A [PageSheet] dims it instead.
  @override
  bool canTransitionTo(TransitionRoute<dynamic> nextRoute) =>
      switch (nextRoute) {
        SheetRoute(_page: SheetPage(kind: ResizableSheet())) => true,
        _ => false,
      };

  @override
  Widget buildModalBarrier() => switch (_page?.kind) {
    PageSheet() => _Dim(
      shown: animation ?? kAlwaysCompleteAnimation,
      covered: _covered,
    ),
    ResizableSheet() || null => const SizedBox.shrink(),
  };

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => switch (_page) {
    final SheetPage<T> page => AppSheet(kind: page.kind, child: page.child),
    null => const SizedBox.shrink(),
  };

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return AnimatedBuilder(
      animation: Listenable.merge([animation, _covered]),
      builder: (context, child) => FractionalTranslation(
        translation: Offset(
          0,
          (reduceMotion ? 0 : 1 - _eased(animation)) +
              switch (_page?.kind) {
                // It may be higher than the one that comes.
                PageSheet() when !reduceMotion => _eased(_covered),
                // Out of sight, but still there: native controls that leave
                // the tree play their entrance again when they come back.
                PageSheet() ||
                ResizableSheet() ||
                null => _covered.isCompleted ? 1 : 0,
              },
        ),
        child: child,
      ),
      child: reduceMotion
          ? FadeTransition(opacity: animation, child: child)
          : child,
    );
  }

  /// Starts fast and slows down, in both directions.
  static double _eased(Animation<double> animation) =>
      (animation.status == AnimationStatus.reverse ? _curve.flipped : _curve)
          .transform(animation.value);
}

/// Darkens what is behind a [PageSheet] and keeps touches from it.
class _Dim extends StatelessWidget {
  const new({required this.shown, required this.covered});

  final Animation<double> shown;

  /// How far a [ResizableSheet] has come up over the page.
  final Animation<double> covered;

  @override
  Widget build(BuildContext context) => sheetsStandAside(context)
      ? const SizedBox.shrink()
      : AnimatedBuilder(
          animation: covered,
          builder: (context, barrier) => covered.isCompleted
              ? const SizedBox.shrink()
              : Opacity(opacity: 1 - covered.value, child: barrier),
          child: FadeTransition(
            opacity: shown,
            child: ModalBarrier(
              color: Theme.of(context).colorScheme.scrim.withValues(alpha: 0.5),
              dismissible: false,
            ),
          ),
        );
}

/// Asks the user for something on a sheet over the page of [context].
/// `null` when they close it without an answer.
///
/// For questions, whose answer goes back to the page that asks. Open a page
/// that has an address with its route.
Future<T?> showSheet<T>(BuildContext context, {required Widget child}) =>
    Navigator.of(context).push(
      SheetRoute<T>(SheetPage<T>(kind: const SheetKind.page(), child: child)),
    );
