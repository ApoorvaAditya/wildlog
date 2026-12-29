import 'package:app_sheets/src/sheet.dart';
import 'package:material_ui/material_ui.dart';

/// The top of a page on a sheet: its name, and the button that closes it. The
/// app supplies the button, in its own style. Starts below the handle.
class SheetTitleBar extends StatelessWidget {
  /// Creates the bar.
  const new({required this.title, required this.closeButton, super.key});

  /// Name of the page.
  final String title;

  /// Closes the sheet: nothing else on the screen does.
  final Widget closeButton;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(
      24,
      AppSheet.handleHeight,
      16,
      8,
    ),
    child: Row(
      spacing: 8,
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        closeButton,
      ],
    ),
  );
}
