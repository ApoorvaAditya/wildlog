import 'package:material_ui/material_ui.dart';

/// Text the user wrote, such as a name or a link: shown as typed and never
/// translated. The pseudo-localization test skips it for that reason.
class UserText extends StatelessWidget {
  /// Shows [text].
  const new(this.text, {this.style, super.key});

  /// What the user wrote.
  final String text;

  /// Optional style.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Text(text, style: style);
}
