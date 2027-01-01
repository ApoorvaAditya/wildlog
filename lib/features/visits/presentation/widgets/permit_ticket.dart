import 'package:app_core/app_core.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/features/visits/presentation/widgets/permit_paper.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A trail permit: a ticket of light paper with [stub] above the tear and
/// [body] below it. Everything on it is themed in dark ink
/// (`AppTheme.ticket`), so read the theme from a context below it.
///
/// Its controls are all drawn by Flutter: native ones would follow the
/// app's look, not the paper's.
class PermitTicket extends HookWidget {
  /// Creates the permit.
  const new({required this.stub, required this.body, super.key});

  /// Above the tear.
  final List<Widget> stub;

  /// Below it.
  final List<Widget> body;

  /// How tall the tear is.
  static const double tearHeight = 28;

  @override
  Widget build(BuildContext context) {
    final outer = Theme.of(context);
    final highContrast = MediaQuery.highContrastOf(context);
    // The form rebuilds on every letter typed.
    final theme = useMemoized(
      () => AppTheme.ticket(outer, highContrast: highContrast),
      [outer.brightness, outer.platform, outer.visualDensity, highContrast],
    );
    // On the light ground the paper needs a line round it.
    final edge = switch (outer.brightness) {
      Brightness.light => some(outer.colorScheme.outline),
      Brightness.dark => none<Color>(),
    };
    final gap = context.spacing.md;
    Widget band(PermitPart part, Widget child) => CustomPaint(
      painter: PermitPaperPainter(
        part: part,
        paper: theme.colorScheme.surface,
        edge: edge,
        perforation: theme.colorScheme.outline,
      ),
      // Gives ink somewhere to land, and the text its colour.
      child: Material(type: MaterialType.transparency, child: child),
    );
    Widget column(List<Widget> children) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );

    return Theme(
      data: theme,
      child: column([
        band(
          PermitPart.stub,
          Padding(
            padding: EdgeInsets.fromLTRB(gap, gap, gap, 0),
            child: column(stub),
          ),
        ),
        band(PermitPart.tear, const SizedBox(height: tearHeight)),
        band(
          PermitPart.body,
          Padding(
            padding: EdgeInsets.fromLTRB(gap, 0, gap, gap),
            child: column(body),
          ),
        ),
      ]),
    );
  }
}

/// The small heading of a field on the permit.
class PermitLabel extends StatelessWidget {
  /// Shows [text].
  const new(this.text, {super.key});

  /// The heading.
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: context.spacing.xs),
    child: Text(
      text,
      style: context.textTheme.labelLarge?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
      ),
    ),
  );
}

/// A day on the permit, written on its line in figures that line up. Tapping
/// it picks another.
class PermitDateField extends StatelessWidget {
  /// Creates the field.
  const new({
    required this.label,
    required this.date,
    required this.onPressed,
    super.key,
  });

  /// What the day is: arriving or leaving.
  final String label;

  /// The day.
  final CalendarDate date;

  /// Called on tap.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final day = l10n.visitDate(date.local);
    return Semantics(
      button: true,
      label: l10n.ticketDateButton(label, day),
      onTap: onPressed,
      excludeSemantics: true,
      child: InkWell(
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PermitLabel(label),
              // The line to write on, which says it can be filled in.
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: context.colorScheme.outline),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(bottom: context.spacing.xs),
                  child: Text(
                    day,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontFamily: AppTheme.monoFont,
                      fontWeight: FontWeight.w700,
                      fontVariations: const [FontVariation('wght', 700)],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Something written in on the permit, as a chip that can be taken off.
///
/// Not an `InputChip`: that one cannot grow with a label that wraps, and
/// these hold names and links.
class PermitChip extends StatelessWidget {
  /// Creates the chip.
  const new({
    required this.label,
    required this.removeLabel,
    required this.onRemoved,
    super.key,
  });

  /// What it says. It may be long, so it wraps.
  final Widget label;

  /// The tooltip and screen reader label of the button that takes it off.
  final String removeLabel;

  /// Called to take it off.
  final VoidCallback onRemoved;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: context.spacing.xs),
    child: Material(
      color: Theme.of(context).chipTheme.backgroundColor,
      borderRadius: BorderRadius.circular(8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                start: context.spacing.sm,
                top: context.spacing.xs,
                bottom: context.spacing.xs,
              ),
              child: DefaultTextStyle.merge(
                style: context.textTheme.labelLarge,
                child: label,
              ),
            ),
          ),
          Semantics(
            button: true,
            child: Tooltip(
              message: removeLabel,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onRemoved,
                child: SizedBox.square(
                  dimension: kMinInteractiveDimension,
                  child: Icon(AppIcons.remove.of(context), size: 18),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// The chip after the others that writes one more in.
class PermitAddChip extends StatelessWidget {
  /// Creates the chip.
  const new({required this.label, required this.onPressed, super.key});

  /// What it adds.
  final String label;

  /// Called on tap; `null` disables the chip.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => ActionChip(
    avatar: Icon(AppIcons.add.of(context)),
    label: Text(label),
    onPressed: onPressed,
  );
}

/// One of the two big switches at the foot of the permit: blaze and ticked
/// when on.
class PermitSwitch extends StatelessWidget {
  /// Creates the switch.
  const new({
    required this.label,
    required this.value,
    required this.onChanged,
    super.key,
  });

  /// What is switched.
  final String label;

  /// Whether it is on.
  final bool value;

  /// Called with the new value.
  final ValueChanged<bool> onChanged;

  /// The height it has at least.
  static const double minHeight = 56;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final ink = value ? scheme.onPrimaryContainer : scheme.onSurface;
    void toggle() => onChanged(!value);
    return Semantics(
      toggled: value,
      label: label,
      onTap: toggle,
      excludeSemantics: true,
      child: Material(
        color: value ? scheme.primaryContainer : scheme.surface,
        animationDuration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : kThemeChangeDuration,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: value ? scheme.primary : scheme.outline,
            width: 2,
          ),
        ),
        child: InkWell(
          customBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          onTap: toggle,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: minHeight),
            child: Padding(
              padding: EdgeInsets.all(context.spacing.sm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // The tick, not only the colour, says it is on.
                  Icon(
                    value ? AppIcons.check.of(context) : null,
                    color: ink,
                    size: MediaQuery.textScalerOf(context).scale(18),
                  ),
                  SizedBox(width: context.spacing.xs),
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: context.textTheme.labelLarge?.copyWith(color: ink),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
