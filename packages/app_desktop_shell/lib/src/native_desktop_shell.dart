import 'dart:async';

import 'package:app_desktop_shell/src/desktop_shell.dart';
import 'package:app_desktop_shell/src/shell_types.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show Size;
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:tray_manager/tray_manager.dart';
import 'package:window_manager/window_manager.dart';

/// Supplies what the shell configures; the app registers one (typically from
/// its localized strings and branding).
abstract interface class DesktopShellSettings {
  /// How the main window starts.
  DesktopWindowConfig get window;

  /// The tray icon, or `None` for no tray.
  Option<TrayConfig> get tray;
}

/// [DesktopShell] backed by `window_manager` and `tray_manager`.
///
/// Typestate: obtained only through [start], which configures the window and
/// tray first. Needs an app-provided [DesktopShellSettings] registration.
@Singleton(as: DesktopShell)
final class NativeDesktopShell implements DesktopShell {
  new _(this._actions);

  /// Whether this platform has a window and tray to configure.
  static bool get isDesktop =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux);

  /// Configures the window and tray described by [settings] (a no-op on
  /// platforms without a desktop shell) and returns the running shell.
  @factoryMethod
  @preResolve
  static Future<NativeDesktopShell> start(DesktopShellSettings settings) async {
    // ignore: close_sinks, tray actions live as long as the app (the shell is an app-lifetime singleton).
    final actions = StreamController<TrayItemId>.broadcast();
    if (isDesktop) {
      // coverage:ignore-start
      // Native calls into the window system: they need a real desktop, so
      // they are exercised by running the app, not by unit tests.
      _configureWindow(settings.window);
      if (settings.tray case Some(value: final tray)) {
        await _configureTray(tray, actions.add);
      }
      // coverage:ignore-end
    }
    return NativeDesktopShell._(actions);
  }

  final StreamController<TrayItemId> _actions;

  @override
  Stream<TrayItemId> get trayActions => _actions.stream;

  // coverage:ignore-start
  static void _configureWindow(DesktopWindowConfig config) {
    WindowManager.instance.getCurrent()
      ?..title = config.title
      ..setSize(Size(config.size.width, config.size.height).toNative(), false);
    final window = WindowManager.instance.getCurrent();
    config.minimumSize.match(
      () {},
      (min) => window?.minimumSize = Size(min.width, min.height).toNative(),
    );
    window
      ?..center()
      ..show();
  }

  /// Kept alive for as long as the app runs: a tray icon that is garbage
  /// collected disappears from the menu bar.
  static final List<TrayIcon> _liveTrayIcons = [];

  static Future<void> _configureTray(
    TrayConfig config,
    void Function(TrayItemId) onChosen,
  ) async {
    final trayIcon = TrayIcon.create();
    final menu = Menu.create();
    if (trayIcon == null || menu == null) return;

    trayIcon.icon = ImageAsset.fromAsset(config.iconAsset);
    if (config.tooltip.isNotEmpty) trayIcon.setTooltip(config.tooltip);
    for (final item in config.items) {
      final entry = MenuItem.createWithLabelAndType(
        item.label,
        MenuItemType.normal,
      );
      if (entry == null) continue;
      entry.addListener((event) {
        if (event is MenuItemClickedEvent) onChosen(item.id);
      });
      menu.addItem(entry);
    }
    trayIcon
      ..setContextMenu(menu)
      ..setContextMenuTrigger(ContextMenuTrigger.rightClicked)
      ..setVisible(true);
    _liveTrayIcons.add(trayIcon);
  }
  // coverage:ignore-end
}
