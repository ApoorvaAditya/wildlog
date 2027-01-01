import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/glyph_button.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/theme/theme_context.dart';

/// How much of the screen a sheet takes.
enum AdaptiveSheetHeight {
  /// As high as what is in it.
  content,

  /// Most of the screen, for long lists and search.
  tall,
}

/// Shows a sheet from the foot of the screen, over everything: a grabber,
/// [title] with a close button, and what [builder] returns. A value popped
/// from it is returned; closing it (the button, a swipe down or a tap beside
/// it) gives `null`.
///
/// The sheet keeps the sides free, and lifts what it holds over the keyboard
/// and the home indicator. With [scrollable], title and content scroll as
/// one; without, the content gets the room that is left.
Future<T?> showAdaptiveSheet<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
  AdaptiveSheetHeight height = .content,
  bool scrollable = true,
}) => showModalBottomSheet<T>(
  context: context,
  // Above the tab bar, and where native buttons learn that they are covered.
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  clipBehavior: Clip.antiAlias,
  backgroundColor: context.colorScheme.surfaceContainerLow,
  shape: switch (UiStyle.of(context)) {
    UiStyle.apple => const RoundedSuperellipseBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
    ),
    UiStyle.material => const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
  },
  builder: (context) => _Sheet(
    title: title,
    height: height,
    scrollable: scrollable,
    child: Builder(builder: builder),
  ),
);

class _Sheet extends StatelessWidget {
  const new({
    required this.title,
    required this.height,
    required this.scrollable,
    required this.child,
  });

  final String title;
  final AdaptiveSheetHeight height;
  final bool scrollable;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final sides = EdgeInsets.symmetric(horizontal: context.spacing.md);
    final header = Padding(
      // The close button's circle is smaller than its tap target, which takes
      // up the difference: its edge lines up with the content's.
      padding: EdgeInsetsDirectional.only(
        start: context.spacing.md,
        end: context.spacing.md - GlyphButton.filledInset,
        bottom: context.spacing.sm,
      ),
      child: Row(
        spacing: context.spacing.sm,
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(title, style: context.textTheme.titleLarge),
            ),
          ),
          GlyphButton(
            icon: AppIcons.close,
            label: MaterialLocalizations.of(context).closeButtonLabel,
            filled: true,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
    final bottom = EdgeInsets.only(
      bottom:
          MediaQuery.viewInsetsOf(context).bottom +
          MediaQuery.paddingOf(context).bottom,
    );
    final body = scrollable
        ? SingleChildScrollView(
            padding: bottom,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                header,
                Padding(padding: sides, child: child),
              ],
            ),
          )
        : Padding(
            padding: bottom,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                header,
                Flexible(
                  child: Padding(padding: sides, child: child),
                ),
              ],
            ),
          );
    final sheet = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Outside the scroll view, so that it can always be dragged.
        const _Grabber(),
        Flexible(child: body),
      ],
    );
    return switch (height) {
      AdaptiveSheetHeight.content => sheet,
      AdaptiveSheetHeight.tall => FractionallySizedBox(
        heightFactor: 0.9,
        child: sheet,
      ),
    };
  }
}

/// The small bar at the top of a sheet that says it can be pulled down.
class _Grabber extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      height: context.spacing.md + context.spacing.xs,
      child: Center(
        child: Container(
          width: 36,
          height: 5,
          decoration: ShapeDecoration(
            color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
            shape: const StadiumBorder(),
          ),
        ),
      ),
    ),
  );
}
