import 'package:app_desktop_shell/src/shell_types.dart';

/// The desktop window and tray, started once at launch. On platforms without
/// a desktop shell (mobile, web) it is inert.
abstract interface class DesktopShell {
  /// Tray menu entries the user chose.
  Stream<TrayItemId> get trayActions;
}
