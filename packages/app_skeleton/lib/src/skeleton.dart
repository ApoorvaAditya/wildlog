import 'package:app_skeleton/src/skeleton_label.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';

/// A loading placeholder: [child] (built from [SkeletonBone]s in the shape of
/// the real content) with a shimmer sweeping across it.
///
/// - Screen readers get one node with [label]; the bones are hidden from
///   them.
/// - With reduced motion (`MediaQuery.disableAnimations`) the bones stay
///   still.
/// - Colours come from the theme's colour scheme, so it fits light, dark and
///   high-contrast themes.
class Skeleton extends HookWidget {
  /// Creates a skeleton around [child].
  const new({required this.label, required this.child, super.key});

  /// What screen readers announce.
  final SkeletonLabel label;

  /// The placeholder layout, made of [SkeletonBone]s.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final base = Color.alphaBlend(
      scheme.onSurface.withValues(alpha: 0.10),
      scheme.surface,
    );
    final highlight = Color.alphaBlend(
      scheme.onSurface.withValues(alpha: 0.04),
      scheme.surface,
    );
    final still = MediaQuery.disableAnimationsOf(context);

    // The controller is created and disposed by the hook; the effect runs or
    // stops the sweep as the reduced-motion setting changes.
    final controller = useAnimationController(
      duration: const Duration(milliseconds: 1500),
    );
    useEffect(() {
      if (still) {
        controller.stop();
      } else {
        controller.repeat();
      }
      return null;
    }, [still]);

    return Semantics(
      container: true,
      label: label.value,
      child: ExcludeSemantics(
        child: _SkeletonColor(
          color: base,
          child: still
              ? child
              : AnimatedBuilder(
                  animation: controller,
                  child: child,
                  builder: (context, child) => ShaderMask(
                    blendMode: BlendMode.srcATop,
                    shaderCallback: (bounds) => LinearGradient(
                      colors: [base, highlight, base],
                      stops: const [0.35, 0.5, 0.65],
                      transform: _Sweep(controller.value),
                    ).createShader(bounds),
                    child: child,
                  ),
                ),
        ),
      ),
    );
  }
}

/// Slides a gradient from one side of its bounds to the other.
class _Sweep extends GradientTransform {
  const new(this.progress);

  final double progress;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final direction = textDirection == TextDirection.rtl ? -1 : 1;
    return Matrix4.translationValues(
      direction * bounds.width * (progress * 2 - 1),
      0,
      0,
    );
  }
}

/// Gives bones the resting colour; the shimmer paints over it.
class _SkeletonColor extends InheritedWidget {
  const new({required this.color, required super.child});

  final Color color;

  static Color? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_SkeletonColor>()?.color;

  @override
  bool updateShouldNotify(_SkeletonColor oldWidget) => color != oldWidget.color;
}

/// One shape of a [Skeleton]: a text line, a circle or a box. Place them in
/// the same layout as the content they stand in for.
///
/// Sizes are checked in debug builds (and at compile time for `const`
/// bones): dimensions are positive and finite, a line's width is a fraction
/// of the space it is given.
class SkeletonBone extends StatelessWidget {
  /// A line of text: [widthFactor] of the available width (greater than 0,
  /// at most 1), [height] tall.
  const new line({double widthFactor = 1, this.height = 14, super.key})
    : assert(widthFactor > 0 && widthFactor <= 1, 'widthFactor is in (0, 1]'),
      assert(height > 0 && height < double.infinity, 'height is positive'),
      widthFactor = widthFactor,
      width = null,
      radius = 4;

  /// A circle (avatar, icon) of [diameter].
  const new circle({required double diameter, super.key})
    : assert(
        diameter > 0 && diameter < double.infinity,
        'diameter is positive',
      ),
      width = diameter,
      height = diameter,
      widthFactor = null,
      radius = diameter / 2;

  /// A rectangle (image, card) of [width] by [height] with rounded corners.
  const new box({
    required double this.width,
    required this.height,
    this.radius = 8,
    super.key,
  }) : assert(width > 0 && width < double.infinity, 'width is positive'),
       assert(height > 0 && height < double.infinity, 'height is positive'),
       assert(radius >= 0, 'radius is not negative'),
       widthFactor = null;

  /// Fraction of the available width, for lines.
  final double? widthFactor;

  /// Fixed width, for circles and boxes.
  final double? width;

  /// Height.
  final double height;

  /// Corner radius.
  final double radius;

  @override
  Widget build(BuildContext context) {
    // Outside a Skeleton there is no shimmer: still a valid, static bone.
    final color =
        _SkeletonColor.maybeOf(context) ??
        Theme.of(context).colorScheme.surfaceContainerHighest;
    final shape = DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: SizedBox(width: width, height: height),
    );
    final factor = widthFactor;
    return factor == null
        ? shape
        : FractionallySizedBox(
            widthFactor: factor,
            alignment: AlignmentDirectional.centerStart,
            child: shape,
          );
  }
}
