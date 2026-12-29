import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Which control vocabulary the app renders with.
///
/// A closed set: every adaptive widget switches over it exhaustively, so a
/// new style is a compile error everywhere until it is handled.
enum UiStyle {
  /// Material 3, drawn by Flutter (Android, Windows, Linux, web).
  material,

  /// Apple's native controls: Liquid Glass on iOS 26+ / macOS 26+, the
  /// matching system controls on earlier versions.
  apple;

  /// The style for [platform]. Web always uses [material]: native views
  /// cannot be embedded in a browser page.
  static UiStyle forPlatform(TargetPlatform platform, {bool isWeb = kIsWeb}) {
    if (isWeb) return UiStyle.material;
    return switch (platform) {
      TargetPlatform.iOS || TargetPlatform.macOS => UiStyle.apple,
      TargetPlatform.android ||
      TargetPlatform.fuchsia ||
      TargetPlatform.linux ||
      TargetPlatform.windows => UiStyle.material,
    };
  }

  /// The style for the current theme's platform (overridable in tests via
  /// `ThemeData.platform`).
  static UiStyle of(BuildContext context) =>
      forPlatform(Theme.of(context).platform);
}
