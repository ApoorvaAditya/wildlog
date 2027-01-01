import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Shown for unknown routes (bad deep links, typed web URLs) instead of a
/// crash or blank screen.
class NotFoundPage extends StatelessWidget {
  /// Creates the not-found page.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ContourBackdrop(
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.notFoundTitle)),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(context.spacing.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.notFoundMessage,
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodyLarge,
                  ),
                  SizedBox(height: context.spacing.md),
                  AdaptiveButton(
                    label: l10n.goHomeButtonLabel,
                    onPressed: () => const HomeRoute().go(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
