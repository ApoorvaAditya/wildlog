import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoButton, CupertinoMenuAnchor, CupertinoMenuItem;
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/app_icon.dart';
import 'package:template/design_system/ui_style.dart';
import 'package:template/theme/theme_context.dart';

/// Something to choose: its name, and the language of the name when that is
/// not the one of the app, so that screen readers pronounce it correctly.
typedef PopUpOption<T> = ({T value, String label, Locale? locale});

/// Shows what is chosen, and opens a menu to choose something else: Apple's
/// pop-up button on Apple platforms, a Material menu elsewhere.
///
/// Apple's comes from `cupertino_ui`, not from UIKit (ADR 0016): the native
/// `CNPopUpButton` cannot give an option a language of its own.
///
/// For more choices than fit next to each other; for a few, use an
/// `AdaptiveSegmentedControl`.
class AdaptivePopUpButton<T> extends StatelessWidget {
  /// Creates the button. [selected] must be the value of one of [options].
  new({
    required this.options,
    required this.selected,
    required this.semanticLabel,
    required this.onChanged,
    super.key,
  }) : assert(
         options.any((option) => option.value == selected),
         'selected must be in options',
       );

  /// What there is, in the order of the menu.
  final List<PopUpOption<T>> options;

  /// The value that is chosen.
  final T selected;

  /// Says what the choice is about. Screen readers add what is chosen.
  final String semanticLabel;

  /// Called with the new value.
  final ValueChanged<T> onChanged;

  /// Height of what can be touched.
  static const double _height = 48;

  @override
  Widget build(BuildContext context) {
    final color = context.colorScheme.onSurfaceVariant;
    return switch (UiStyle.of(context)) {
      UiStyle.apple => CupertinoMenuAnchor(
        menuChildren: [
          for (final (:value, :label, :locale) in options)
            Semantics(
              selected: value == selected,
              child: CupertinoMenuItem(
                decoration: _surface(context),
                // The others stay in line with the one that is chosen.
                leading: Opacity(
                  opacity: value == selected ? 1 : 0,
                  child: Icon(AppIcons.check.of(context), size: 18),
                ),
                onPressed: () => onChanged(value),
                child: Text(label, locale: locale),
              ),
            ),
        ],
        builder: (context, controller, _) => CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: const Size.square(_height),
          onPressed: () => _toggle(controller),
          child: _chosen(context, color),
        ),
      ),
      UiStyle.material => MenuAnchor(
        menuChildren: [
          for (final (:value, :label, :locale) in options)
            Semantics(
              selected: value == selected,
              child: MenuItemButton(
                trailingIcon: value == selected
                    ? Icon(AppIcons.check.of(context), size: 20)
                    : null,
                onPressed: () => onChanged(value),
                child: Text(label, locale: locale),
              ),
            ),
        ],
        builder: (context, controller, _) => TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: const Size.square(_height),
            foregroundColor: color,
          ),
          onPressed: () => _toggle(controller),
          child: _chosen(context, color),
        ),
      ),
    };
  }

  /// Hides the page behind the menu, whose own surface lets it shine through
  /// the names.
  WidgetStateProperty<BoxDecoration> _surface(BuildContext context) {
    final scheme = context.colorScheme;
    return WidgetStateProperty.resolveWith(
      (states) => BoxDecoration(
        backgroundBlendMode: BlendMode.srcOver,
        color: Color.alphaBlend(
          scheme.onSurface.withValues(alpha: states.isEmpty ? 0 : 0.1),
          scheme.surfaceContainerHighest,
        ),
      ),
    );
  }

  Widget _chosen(BuildContext context, Color color) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: 4,
    children: [
      for (final (:value, :label, :locale) in options)
        if (value == selected)
          Flexible(
            child: Text(
              label,
              // What the button is about, too.
              semanticsLabel: '$semanticLabel, $label',
              locale: locale,
              style: context.textTheme.bodyLarge?.copyWith(color: color),
            ),
          ),
      Icon(AppIcons.choose.of(context), size: 18, color: color),
    ],
  );

  static void _toggle(MenuController controller) =>
      controller.isOpen ? controller.close() : controller.open();
}
