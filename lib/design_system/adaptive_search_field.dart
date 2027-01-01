import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoSearchTextField;
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A filled, rounded search field in the app's font: Apple's on Apple
/// platforms, a Material text field elsewhere.
class AdaptiveSearchField extends StatelessWidget {
  /// Creates the field.
  const new({
    required this.placeholder,
    required this.onChanged,
    this.autofocus = false,
    super.key,
  });

  /// What to search for, shown while the field is empty.
  final String placeholder;

  /// Called with the text as it changes.
  final ValueChanged<String> onChanged;

  /// Whether the keyboard comes up with the field.
  final bool autofocus;

  static const BorderRadius _radius = BorderRadius.all(Radius.circular(16));

  @override
  Widget build(BuildContext context) {
    final fill = context.colorScheme.surfaceContainerHigh;
    final text = context.textTheme.bodyLarge;
    final hint = text?.copyWith(color: context.colorScheme.onSurfaceVariant);
    return switch (UiStyle.of(context)) {
      UiStyle.apple => CupertinoSearchTextField(
        autofocus: autofocus,
        placeholder: placeholder,
        style: text,
        placeholderStyle: hint,
        backgroundColor: fill,
        borderRadius: _radius,
        itemColor: context.colorScheme.onSurfaceVariant,
        // As high as a finger is wide.
        padding: const EdgeInsetsDirectional.fromSTEB(8, 13, 8, 13),
        onChanged: onChanged,
      ),
      UiStyle.material => TextField(
        autofocus: autofocus,
        style: text,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: placeholder,
          hintStyle: hint,
          filled: true,
          fillColor: fill,
          prefixIcon: Icon(AppIcons.search.of(context)),
          border: const OutlineInputBorder(
            borderRadius: _radius,
            borderSide: BorderSide.none,
          ),
        ),
        onChanged: onChanged,
      ),
    };
  }
}
