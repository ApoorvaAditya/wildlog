import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Rows that belong together, on one rounded card, like the lists of Apple's
/// settings. For settings and forms.
class GroupedSection extends StatelessWidget {
  /// Creates the section.
  const new({
    required this.children,
    this.header,
    this.footer,
    this.error,
    super.key,
  });

  /// Name of the section, above the card.
  final String? header;

  /// Explanation below the card.
  final String? footer;

  /// What is wrong with what the rows say. Shown below the card.
  final String? error;

  /// The rows.
  final List<Widget> children;

  /// The corner radius of the card, as on every card of the app.
  static const double radius = 16;

  @override
  Widget build(BuildContext context) {
    final inset = EdgeInsets.symmetric(horizontal: context.spacing.md);
    final color = context.colorScheme.onSurfaceVariant;
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          if (header case final String header)
            Padding(
              padding: inset,
              child: Semantics(
                container: true,
                header: true,
                child: Text(
                  header,
                  style: context.textTheme.titleSmall?.copyWith(color: color),
                ),
              ),
            ),
          Material(
            color: context.colorScheme.surfaceContainerHigh,
            shape: const RoundedSuperellipseBorder(
              borderRadius: BorderRadius.all(Radius.circular(radius)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, child) in children.indexed) ...[
                  if (index > 0)
                    Divider(
                      height: 0.5,
                      thickness: 0.5,
                      indent: context.spacing.md,
                      endIndent: context.spacing.md,
                    ),
                  child,
                ],
              ],
            ),
          ),
          if (error case final String error)
            Padding(
              padding: inset,
              child: Semantics(
                container: true,
                liveRegion: true,
                child: Text(
                  error,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.error,
                  ),
                ),
              ),
            ),
          if (footer case final String footer)
            Padding(
              padding: inset,
              child: Semantics(
                container: true,
                child: Text(
                  footer,
                  style: context.textTheme.bodySmall?.copyWith(color: color),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// One row of a [GroupedSection].
class GroupedRow extends StatelessWidget {
  /// Creates a row.
  const new({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    super.key,
  }) : _isChosen = null,
       _isAction = false;

  /// Creates a row that is one of several to choose from. A tick marks the
  /// one that is on.
  const new choice({
    required this.title,
    required bool this._isChosen,
    required this.onTap,
    this.subtitle,
    super.key,
  }) : leading = null,
       trailing = null,
       _isAction = false;

  /// Creates a row that deletes something, like a button in a list of
  /// settings: red, and dimmed and off while [onTap] is `null`.
  const new destructive({required this.title, required this.onTap, super.key})
    : subtitle = null,
      leading = null,
      trailing = null,
      _isChosen = null,
      _isAction = true;

  /// What the row is about.
  final Widget title;

  /// More about it, below.
  final Widget? subtitle;

  /// In front of the text.
  final Widget? leading;

  /// At the end of the row.
  final Widget? trailing;

  /// Called on tap.
  final VoidCallback? onTap;

  final bool? _isChosen;
  final bool _isAction;

  @override
  Widget build(BuildContext context) {
    final isChosen = _isChosen;
    return MergeSemantics(
      child: Semantics(
        inMutuallyExclusiveGroup: isChosen == null ? null : true,
        checked: isChosen,
        button: _isAction || (isChosen == null && onTap != null) ? true : null,
        enabled: _isAction ? onTap != null : null,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.spacing.md,
                vertical: 12,
              ),
              child: Row(
                spacing: 12,
                children: [
                  ?leading,
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 2,
                      children: [
                        DefaultTextStyle.merge(
                          style: _titleStyle(context),
                          child: title,
                        ),
                        if (subtitle case final Widget subtitle)
                          DefaultTextStyle.merge(
                            style: context.textTheme.bodySmall?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                            child: subtitle,
                          ),
                      ],
                    ),
                  ),
                  if (isChosen != null)
                    Opacity(
                      opacity: isChosen ? 1 : 0,
                      child: Icon(AppIcons.check.of(context), size: 22),
                    ),
                  if (trailing case final Widget trailing)
                    IconTheme.merge(
                      data: IconThemeData(
                        size: 20,
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                      child: trailing,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  TextStyle? _titleStyle(BuildContext context) {
    final style = context.textTheme.bodyLarge;
    if (!_isAction) return style;
    return style?.copyWith(
      color: onTap == null
          ? context.colorScheme.onSurfaceVariant
          : context.colorScheme.error,
    );
  }
}
