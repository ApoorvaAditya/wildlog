import 'package:material_ui/material_ui.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A choice among a few [values], in the look of the tab bar: a panel whose
/// parts share the width, with the one that is on raised.
class FieldSegmentedControl<T> extends StatelessWidget {
  /// Creates the control. [selected] must be one of [values].
  new({
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.semanticLabel,
    required this.onChanged,
    super.key,
  }) : assert(values.contains(selected), 'selected must be in values');

  /// What there is to choose from, in order.
  final List<T> values;

  /// The value that is on.
  final T selected;

  /// The text of a value.
  final String Function(T value) labelOf;

  /// What the choice is about, for screen readers.
  final String semanticLabel;

  /// Called with the value the user picked.
  final ValueChanged<T> onChanged;

  static const double _radius = 16;
  static const double _inset = 4;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final last = values.length - 1;
    final place = last == 0 ? 0.0 : values.indexOf(selected) / last * 2 - 1;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: semanticLabel,
      // A Material, not a Container, so the ink shows on it.
      child: Material(
        color: colors.surfaceContainer,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
          side: BorderSide(color: colors.outlineVariant),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedAlign(
                alignment: AlignmentDirectional(place, 0),
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                child: FractionallySizedBox(
                  widthFactor: 1 / values.length,
                  heightFactor: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(_inset),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(_radius - _inset),
                        border: Border.all(color: colors.outlineVariant),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                for (final value in values)
                  Expanded(
                    child: _Segment(
                      label: labelOf(value),
                      isSelected: value == selected,
                      onTap: () => onChanged(value),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const new({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: isSelected,
    inMutuallyExclusiveGroup: true,
    label: label,
    onTap: onTap,
    excludeSemantics: true,
    child: InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Center(
          heightFactor: 1,
          child: Padding(
            padding: EdgeInsets.all(context.spacing.sm),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                style: context.textTheme.titleMedium?.copyWith(
                  color: isSelected
                      ? context.colorScheme.onSurface
                      : context.colorScheme.onSurfaceVariant,
                  fontWeight: isSelected ? null : FontWeight.w500,
                  fontVariations: isSelected
                      ? null
                      : const [FontVariation('wght', 500)],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
