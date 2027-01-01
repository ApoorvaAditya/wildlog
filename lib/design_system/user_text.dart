import 'package:material_ui/material_ui.dart';

/// Text the user wrote, such as a name or a link: shown as typed and never
/// translated. The pseudo-localization test skips it for that reason.
class UserText extends StatelessWidget {
  /// Shows [text].
  const new(this.text, {this.style, this.maxLines, this.overflow, super.key});

  /// What the user wrote.
  final String text;

  /// Optional style.
  final TextStyle? style;

  /// The most lines shown, all of them by default.
  final int? maxLines;

  /// What happens to the rest.
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: style, maxLines: maxLines, overflow: overflow);
}
