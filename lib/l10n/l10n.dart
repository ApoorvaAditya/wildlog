import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:template/l10n/gen/app_localizations.dart';

export 'package:template/l10n/gen/app_localizations.dart';

/// Delegates every app root must use. Delegates of packages go here, too.
///
/// The Material and Cupertino ones come from `material_ui` and `cupertino_ui`.
/// Those of `flutter_localizations` belong to the deprecated libraries, and
/// with them other languages than English would fail.
const List<LocalizationsDelegate<Object>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
];

/// Short-hand for the generated [AppLocalizations].
extension AppLocalizationsContext on BuildContext {
  /// Localized strings for the current locale.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
