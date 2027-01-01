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

/// The corners of everything written in or pressed on the permit.
const BorderRadius _corners = BorderRadius.all(Radius.circular(10));

/// The shade of paper that says something can be written or pressed there.
Color? _shade(BuildContext context) =>
    Theme.of(context).chipTheme.backgroundColor;

/// A field of the permit: its [label], then what fills it in.
class PermitGroup extends StatelessWidget {
  /// Creates the field.
  const new({required this.label, required this.children, super.key});

  /// The heading.
  final String label;

  /// What is below it, one under the other.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      PermitLabel(label),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: children,
      ),
    ],
  );
}

/// A shaded box at least as high as a finger needs, which all that is not
/// typed in sits in. [onTap] makes the whole of it a button.
class PermitWell extends StatelessWidget {
  /// Creates the box.
  const new({required this.child, this.onTap, super.key});

  /// What is in it.
  final Widget child;

  /// Called on tap.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: _shade(context),
    borderRadius: _corners,
    child: InkWell(
      borderRadius: _corners,
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: kMinInteractiveDimension),
        child: child,
      ),
    ),
  );
}

/// A place to type on the permit: a shaded box, with its [label], if it has
/// one, above it and not floating inside it.
class PermitTextField extends StatelessWidget {
  /// Creates the field.
  const new({
    required this.controller,
    this.label,
    this.hint,
    this.error,
    this.keyboardType,
    this.maxLength,
    this.minLines,
    this.maxLines = 1,
    this.onSubmitted,
    super.key,
  });

  /// Holds what is typed.
  final TextEditingController controller;

  /// The heading above the box.
  final String? label;

  /// What the empty box says.
  final String? hint;

  /// What is wrong with what is typed.
  final String? error;

  /// The keyboard to type it with.
  final TextInputType? keyboardType;

  /// The most characters it takes.
  final int? maxLength;

  /// The fewest lines it shows.
  final int? minLines;

  /// The most lines it grows to.
  final int maxLines;

  /// Called on the keyboard's Done.
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    OutlineInputBorder border([BorderSide side = BorderSide.none]) =>
        OutlineInputBorder(
          borderRadius: _corners,
          borderSide: side,
          // Without it the text starts further in than in the other boxes.
          gapPadding: 0,
        );
    final field = TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLength: maxLength,
      minLines: minLines,
      maxLines: maxLines,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        hintText: hint,
        hintMaxLines: 2,
        errorText: error,
        errorMaxLines: 3,
        counterText: '',
        filled: true,
        fillColor: _shade(context),
        hoverColor: Colors.transparent,
        contentPadding: EdgeInsets.all(context.spacing.sm + context.spacing.xs),
        constraints: const BoxConstraints(minHeight: kMinInteractiveDimension),
        enabledBorder: border(),
        focusedBorder: border(BorderSide(color: scheme.primary, width: 1.5)),
        errorBorder: border(BorderSide(color: scheme.error)),
        focusedErrorBorder: border(BorderSide(color: scheme.error, width: 1.5)),
      ),
    );
    return switch (label) {
      null => field,
      // Read as one: the heading names the field.
      final String label => MergeSemantics(
        child: PermitGroup(label: label, children: [field]),
      ),
    };
  }
}

/// A day on the permit, in figures that line up. Tapping it picks another.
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PermitLabel(label),
          PermitWell(
            onTap: onPressed,
            child: Padding(
              padding: EdgeInsets.all(context.spacing.sm + context.spacing.xs),
              // Kept on one line: half a narrow phone is only just wide
              // enough for it.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  day,
                  maxLines: 1,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontFamily: AppTheme.monoFont,
                    fontWeight: FontWeight.w700,
                    fontVariations: const [FontVariation('wght', 700)],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Something written in on the permit, on a line of its own that can be taken
/// off.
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
  Widget build(BuildContext context) => Material(
    color: _shade(context),
    borderRadius: _corners,
    child: Row(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: context.spacing.sm + context.spacing.xs,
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
  );
}

/// The button that writes one more in, as wide as the fields above it.
class PermitAddButton extends StatelessWidget {
  /// Creates the button.
  const new({required this.label, required this.onPressed, super.key});

  /// What it adds.
  final String label;

  /// Called on tap; `null` disables the button.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => TextButton.icon(
    style: TextButton.styleFrom(
      backgroundColor: context.colorScheme.primary.withValues(alpha: 0.1),
      disabledBackgroundColor: Theme.of(context).chipTheme.disabledColor,
      minimumSize: const Size.fromHeight(kMinInteractiveDimension),
      padding: EdgeInsets.all(context.spacing.sm),
      shape: const RoundedRectangleBorder(borderRadius: _corners),
      textStyle: context.textTheme.labelLarge,
    ),
    icon: Icon(
      AppIcons.add.of(context),
      size: MediaQuery.textScalerOf(context).scale(18),
    ),
    label: Text(label, textAlign: TextAlign.center),
    onPressed: onPressed,
  );
}

/// One of the two big switches at the foot of the permit: blaze and ticked
/// when on. Off, its label is in the middle; on, the tick fades in before it
/// and the two are in the middle together.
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

  /// How long the tick takes to come and go.
  static const Duration tickDuration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final ink = value ? scheme.onPrimaryContainer : scheme.onSurface;
    final still = MediaQuery.disableAnimationsOf(context);
    void toggle() => onChanged(!value);
    return Semantics(
      toggled: value,
      label: label,
      onTap: toggle,
      excludeSemantics: true,
      child: Material(
        color: value ? scheme.primaryContainer : scheme.surface,
        animationDuration: still ? Duration.zero : tickDuration,
        shape: RoundedRectangleBorder(
          borderRadius: _corners,
          side: BorderSide(
            color: value ? scheme.primary : scheme.outline,
            width: 2,
          ),
        ),
        child: InkWell(
          borderRadius: _corners,
          onTap: toggle,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: minHeight),
            child: Padding(
              padding: EdgeInsets.all(context.spacing.sm),
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: value ? 1 : 0),
                duration: still ? Duration.zero : tickDuration,
                curve: Curves.easeOut,
                builder: (context, shown, text) => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // The tick, not only the colour, says it is on. It
                    // takes no room when off, so the label is centred.
                    if (shown > 0)
                      ClipRect(
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          widthFactor: shown,
                          heightFactor: 1,
                          child: Padding(
                            padding: EdgeInsetsDirectional.only(
                              end: context.spacing.xs,
                            ),
                            child: Opacity(
                              opacity: shown,
                              child: Icon(
                                AppIcons.check.of(context),
                                color: ink,
                                size: MediaQuery.textScalerOf(context)
                                    .scale(18),
                              ),
                            ),
                          ),
                        ),
                      ),
                    Flexible(child: text ?? const SizedBox.shrink()),
                  ],
                ),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  textWidthBasis: TextWidthBasis.longestLine,
                  style: context.textTheme.labelLarge?.copyWith(color: ink),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
