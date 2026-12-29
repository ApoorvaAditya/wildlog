import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:template/l10n/l10n.dart';

/// What replaces a widget that threw while building: a short, localized
/// message instead of the grey (release) or red (debug) default.
///
/// It can be built above `Localizations`, `Theme` and `Directionality` (the
/// failure may be in any of them), so it looks the language up from the
/// platform [locale], falls back to English, sets its own text direction and
/// styling, and never throws: if even this fails, it shows nothing.
///
/// [showDetails] (debug builds) adds the error text for the developer.
Widget buildErrorScreen(
  FlutterErrorDetails details, {
  required bool showDetails,
  required Locale locale,
}) {
  try {
    final l10n = _localizationsFor(locale);
    final rtl = Bidi.isRtlLanguage(locale.languageCode);
    return Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      // No Theme exists here, so the colours and the text style are written
      // out; the failure screen must not depend on anything that can fail.
      child: ColoredBox(
        color: const Color(0xFFF5F5F5),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Semantics(
              liveRegion: true,
              child: Text(
                showDetails
                    ? '${l10n.errorScreenMessage}\n\n'
                          '${details.exceptionAsString()}'
                    : l10n.errorScreenMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF212121),
                  fontSize: 16,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  } on Object {
    return const SizedBox.shrink();
  }
}

AppLocalizations _localizationsFor(Locale locale) {
  final supported = AppLocalizations.supportedLocales.any(
    (l) => l.languageCode == locale.languageCode,
  );
  return lookupAppLocalizations(
    supported ? Locale(locale.languageCode) : const Locale('en'),
  );
}

/// Makes [buildErrorScreen] the app's [ErrorWidget.builder]. Called once from
/// `bootstrap`; [showDetails] is true outside release builds.
void installErrorScreen({required bool showDetails}) {
  ErrorWidget.builder = (details) => buildErrorScreen(
    details,
    showDetails: showDetails,
    locale: PlatformDispatcher.instance.locale,
  );
}

/// Whether error details should be shown: every build but release.
bool get showErrorDetails => !kReleaseMode;
