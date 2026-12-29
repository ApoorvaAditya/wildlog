// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'DDD Template';

  @override
  String get counterAppBarTitle => 'Counter';

  @override
  String get counterValueLabel => 'Current value';

  @override
  String counterValue(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String counterValueSemanticLabel(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return 'Current value: $valueString';
  }

  @override
  String get counterIncrementTooltip => 'Increase counter';

  @override
  String get counterDecrementTooltip => 'Decrease counter';

  @override
  String get counterKeyboardHint =>
      'Use the arrow keys or + and − to change the value';

  @override
  String get counterErrorStorage =>
      'Couldn\'t access saved data. Please try again.';

  @override
  String get counterErrorCorruptedData =>
      'Saved counter data couldn\'t be read.';

  @override
  String counterErrorBelowMinimum(int min) {
    final intl.NumberFormat minNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String minString = minNumberFormat.format(min);

    return 'The counter can\'t go below $minString.';
  }

  @override
  String counterErrorAboveMaximum(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'The counter can\'t go above $maxString.';
  }

  @override
  String get loadingSemanticLabel => 'Loading';

  @override
  String get retryButtonLabel => 'Try again';

  @override
  String get doneButtonLabel => 'Done';

  @override
  String get notFoundTitle => 'Page not found';

  @override
  String get notFoundMessage => 'The page you\'re looking for doesn\'t exist.';

  @override
  String get goHomeButtonLabel => 'Go to home';

  @override
  String get startupErrorMessage =>
      'The app couldn\'t start. Please close it and try again.';

  @override
  String get errorScreenMessage =>
      'Something went wrong on this screen. Go back and try again.';

  @override
  String get networkErrorNoConnection =>
      'You\'re offline. Check your connection and try again.';

  @override
  String get networkErrorTimeout =>
      'The request took too long. Please try again.';

  @override
  String get networkErrorUnauthorized =>
      'Your session has expired. Please sign in again.';

  @override
  String get networkErrorForbidden => 'You don\'t have permission to do that.';

  @override
  String get networkErrorNotFound =>
      'We couldn\'t find what you were looking for.';

  @override
  String get networkErrorRequestRejected =>
      'The request couldn\'t be completed.';

  @override
  String get networkErrorServer =>
      'Something went wrong on our side. Please try again later.';

  @override
  String get networkErrorBadResponse =>
      'We received an unexpected response. Please try again.';

  @override
  String get networkErrorCancelled => 'The request was cancelled.';

  @override
  String get networkErrorBadCertificate =>
      'A secure connection couldn\'t be established.';

  @override
  String get networkErrorUnexpected =>
      'Something went wrong. Please try again.';

  @override
  String get languageName => 'English';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsOpenTooltip => 'Open settings';

  @override
  String get settingsThemeSection => 'Theme';

  @override
  String get settingsThemeSystem => 'System default';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get settingsErrorStorage =>
      'Couldn\'t save your settings. Please try again.';

  @override
  String get settingsErrorCorruptedData =>
      'Your saved settings couldn\'t be read, so defaults are in use.';

  @override
  String get postsTitle => 'Posts';

  @override
  String get postsEmpty => 'There are no posts yet.';

  @override
  String get postsOpenTooltip => 'Open posts';

  @override
  String postsOfflineNotice(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'You\'re offline. Showing posts saved on $dateString.';
  }

  @override
  String get offlineDataSection => 'Offline data';

  @override
  String get offlineDataDescription =>
      'Saved copies let the app show your last data when you have no connection. Clearing them frees space; the next time you\'re offline, that data won\'t be available.';

  @override
  String get offlineDataClearButton => 'Clear offline data';

  @override
  String get offlineDataCleared => 'Offline data cleared.';

  @override
  String get offlineDataClearFailed =>
      'Couldn\'t clear all offline data. Please try again.';
}
