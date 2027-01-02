import 'package:material_ui/material_ui.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The heading of a part of a screen, with the same room around it on every
/// screen. The sides are the screen's to keep.
class SectionHeading extends StatelessWidget {
  /// Creates the heading.
  const new(this.title, {this.help, this.action, super.key});

  /// What the part is about.
  final String title;

  /// A line that explains it, below.
  final String? help;

  /// A button that is about the part, across from the title.
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(
      top: context.spacing.lg,
      bottom: context.spacing.sm,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.xs,
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(title, style: context.textTheme.headlineSmall),
              ),
            ),
            ?action,
          ],
        ),
        if (help case final String help)
          Text(
            help,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    ),
  );
}
