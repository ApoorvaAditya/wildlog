import 'dart:math' as math;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_stamp_painter.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The user's status for a park, as a stamp album: a place for each of the
/// three ways of having been there, with the stamp in the chosen one, and
/// "Not visited" as a line below. Screen readers get four radio buttons.
class ParkStatusPicker extends StatelessWidget {
  /// Shows [status] and reports another choice to [onChanged]. With
  /// [hasVisits], "Not visited" cannot be chosen.
  const new({
    required this.status,
    required this.hasVisits,
    required this.onChanged,
    super.key,
  });

  /// The status that is on.
  final ParkStatus status;

  /// Whether a visit to the park is logged.
  final bool hasVisits;

  /// Called with the status pressed.
  final ValueChanged<ParkStatus> onChanged;

  /// The lowest a place gets.
  static const double placeHeight = 80;

  /// From this share of the normal text size, the places are one column.
  static const double _columnScale = 1.3;

  @override
  Widget build(BuildContext context) {
    final isColumn =
        MediaQuery.textScalerOf(context).scale(10) > 10 * _columnScale;
    final places = [
      for (final option in ParkStatus.values)
        if (option.isVisited)
          _Place(
            status: option,
            isChosen: option == status,
            isWide: isColumn,
            onTap: () => onChanged(option),
          ),
    ];
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: context.l10n.parkStatusSection,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          if (isColumn)
            ...places
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: context.spacing.sm,
                children: [for (final place in places) Expanded(child: place)],
              ),
            ),
          _NotVisited(
            isChosen: status == ParkStatus.notVisited,
            isLocked: hasVisits,
            onTap: () => onChanged(ParkStatus.notVisited),
          ),
        ],
      ),
    );
  }
}

/// What a pressed or focused place is tinted with.
WidgetStateProperty<Color> _overlay(BuildContext context) {
  final ink = context.colorScheme.onSurface;
  return WidgetStateProperty.resolveWith(
    (states) =>
        ink.withValues(alpha: states.contains(WidgetState.focused) ? 0.16 : 0),
  );
}

class _Place extends HookWidget {
  const new({
    required this.status,
    required this.isChosen,
    required this.isWide,
    required this.onTap,
  });

  final ParkStatus status;
  final bool isChosen;

  /// Whether the place is as wide as the page: the mark and name then sit in
  /// a line, and the stamp lies straight, or its ends would cover the places
  /// above and below.
  final bool isWide;
  final VoidCallback onTap;

  /// A stamp is never stuck quite straight.
  static const double _tilt = -3 * math.pi / 180;

  /// How large the stamp is as it comes down.
  static const double _drop = 1.25;

  static const Duration _landing = Duration(milliseconds: 250);

  @override
  Widget build(BuildContext context) {
    final isPressed = useState(false);
    final isStill = MediaQuery.disableAnimationsOf(context);
    return MergeSemantics(
      child: Semantics(
        inMutuallyExclusiveGroup: true,
        checked: isChosen,
        label: status.label(context.l10n),
        child: InkWell(
          onTap: onTap,
          onHighlightChanged: (value) => isPressed.value = value,
          splashFactory: NoSplash.splashFactory,
          overlayColor: _overlay(context),
          borderRadius: BorderRadius.circular(16),
          child: ExcludeSemantics(
            child: AnimatedScale(
              scale: isPressed.value ? 0.95 : 1,
              duration: isStill ? Duration.zero : _landing ~/ 2,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minHeight: ParkStatusPicker.placeHeight,
                ),
                child: AnimatedSwitcher(
                  duration: isStill ? Duration.zero : _landing,
                  switchInCurve: Curves.easeOut,
                  layoutBuilder: (current, previous) => Stack(
                    fit: StackFit.passthrough,
                    children: [...previous, ?current],
                  ),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                      scale: Tween<double>(
                        begin: child.key == const ValueKey(true) ? _drop : 1,
                        end: 1,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: KeyedSubtree(
                    key: ValueKey(isChosen),
                    child: isChosen
                        ? Transform.rotate(
                            angle: isWide ? 0 : _tilt,
                            child: _Stamp(status, isWide: isWide),
                          )
                        : _Empty(status, isWide: isWide),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Stamp extends StatelessWidget {
  const new(this.status, {required this.isWide});

  final ParkStatus status;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final colors = AppTheme.stampColors(
      context.colorScheme.brightness,
      highContrast: MediaQuery.highContrastOf(context),
    );
    return CustomPaint(
      painter: PerforatedPaperPainter(color: colors.surface),
      child: _Face(
        isWide: isWide,
        mark: CustomPaint(
          size: const Size.square(28),
          painter: StatusMarkPainter(
            status: status,
            color: status.color(colors),
          ),
        ),
        label: status.label(context.l10n),
        style: context.textTheme.titleSmall?.copyWith(
          fontFamily: AppTheme.slabFont,
          fontWeight: FontWeight.w700,
          color: colors.onSurface,
          height: 1.1,
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const new(this.status, {required this.isWide});

  final ParkStatus status;
  final bool isWide;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: DashedPlacePainter(
      color: context.colorScheme.onSurfaceVariant,
      radius: 16,
    ),
    child: _Face(
      isWide: isWide,
      mark: StatusMark(status: status, size: 22),
      label: status.label(context.l10n),
      style: context.textTheme.bodySmall?.copyWith(
        color: context.colorScheme.onSurface,
        height: 1.15,
      ),
    ),
  );
}

/// The mark over the name, in the middle of its place, or before it when the
/// place is wide.
class _Face extends StatelessWidget {
  const new({
    required this.mark,
    required this.label,
    required this.style,
    required this.isWide,
  });

  final bool isWide;

  final Widget mark;
  final String label;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.all(context.spacing.sm),
    child: isWide
        ? Row(
            spacing: context.spacing.md,
            children: [
              mark,
              Expanded(child: Text(label, style: style)),
            ],
          )
        : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: context.spacing.xs,
            children: [
              mark,
              Text(label, textAlign: TextAlign.center, style: style),
            ],
          ),
  );
}

class _NotVisited extends StatelessWidget {
  const new({
    required this.isChosen,
    required this.isLocked,
    required this.onTap,
  });

  final bool isChosen;
  final bool isLocked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final quiet = context.colorScheme.onSurfaceVariant;
    final radius = BorderRadius.circular(16);
    return MergeSemantics(
      child: Semantics(
        inMutuallyExclusiveGroup: true,
        checked: isChosen,
        enabled: !isLocked,
        child: Material(
          color: isChosen
              ? context.colorScheme.surfaceContainerHigh
              : context.colorScheme.surface.withValues(alpha: 0),
          borderRadius: radius,
          child: InkWell(
            onTap: isLocked ? null : onTap,
            splashFactory: NoSplash.splashFactory,
            overlayColor: _overlay(context),
            borderRadius: radius,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: context.spacing.md,
                  vertical: context.spacing.sm,
                ),
                child: Row(
                  spacing: context.spacing.sm,
                  children: [
                    const StatusMark(status: ParkStatus.notVisited, size: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        spacing: context.spacing.xs,
                        children: [
                          Text(
                            ParkStatus.notVisited.label(l10n),
                            style: context.textTheme.bodyLarge,
                          ),
                          if (isLocked)
                            Text(
                              l10n.parkStatusVisitedHint,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: quiet,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (isLocked)
                      Icon(AppIcons.lock.of(context), size: 20, color: quiet)
                    else if (isChosen)
                      Icon(AppIcons.check.of(context), size: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
