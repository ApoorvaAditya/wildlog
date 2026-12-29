import 'package:material_ui/material_ui.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/theme/app_theme.dart';

/// Phone-sized frame for screen goldens.
const Size goldenPhoneSize = Size(390, 720);

/// Wraps a screen for a golden scenario with the app's localizations and
/// [theme] (alchemist only provides a bare `MaterialApp`).
///
/// [textDirection] lays the screen out right to left to catch layouts that
/// only work left to right (the English strings are kept, so what is checked
/// is the mirroring, not the translation).
Widget goldenScreen(
  Widget child, {
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
}) => SizedBox.fromSize(
  size: goldenPhoneSize,
  child: Localizations(
    locale: const Locale('en'),
    delegates: appLocalizationsDelegates,
    child: Directionality(
      textDirection: textDirection,
      child: Theme(data: theme ?? AppTheme.light(), child: child),
    ),
  ),
);
