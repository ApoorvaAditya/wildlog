import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoAlertDialog, CupertinoDialogAction, CupertinoDialogRoute;
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/l10n/l10n.dart';

/// The last alert of each navigator.
final Expando<Route<void>> _alerts = Expando();

/// Tells the user how something went, above all that it did not work, in the
/// way the platform does: an alert with OK on Apple platforms, a snack bar
/// elsewhere. A newer notice takes the place of one that is still showing.
void showNotice(BuildContext context, String message) {
  switch (UiStyle.of(context)) {
    case UiStyle.apple:
      _alert(context, message);
    case UiStyle.material:
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
  }
}

void _alert(BuildContext context, String message) {
  final navigator = Navigator.of(context, rootNavigator: true);
  // Alerts never stack: a newer one takes the place of one that is open.
  if (_alerts[navigator] case final Route<void> open when open.isActive) {
    navigator.removeRoute(open);
  }
  final alert = CupertinoDialogRoute<void>(
    context: context,
    // Only OK puts an alert away.
    barrierDismissible: false,
    builder: (context) => CupertinoAlertDialog(
      title: Text(message),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.okButtonLabel),
        ),
      ],
    ),
  );
  _alerts[navigator] = alert;
  navigator.push(alert);
}
