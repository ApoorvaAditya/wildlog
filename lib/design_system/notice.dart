import 'package:material_ui/material_ui.dart';

/// Tells the user that something did not work, in the way the platform does.
/// A newer notice takes the place of one that is still showing.
void showNotice(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
