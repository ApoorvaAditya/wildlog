// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Wildlog';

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

  @override
  String get homeViewSemanticLabel => 'Show parks as';

  @override
  String get homeViewMap => 'Map';

  @override
  String get homeViewList => 'List';

  @override
  String parkStatusCount(String status, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$status: $countString';
  }

  @override
  String get parkStatusCompleted => 'Completed';

  @override
  String get parkStatusMostlyComplete => 'Mostly complete';

  @override
  String get parkStatusNeedToGoBack => 'Need to go back';

  @override
  String get parkStatusNotVisited => 'Not visited';

  @override
  String get parkStatusSection => 'Your status';

  @override
  String parkEstablished(DateTime year) {
    final intl.DateFormat yearDateFormat = intl.DateFormat.y(localeName);
    final String yearString = yearDateFormat.format(year);

    return 'Established $yearString';
  }

  @override
  String parkBestMonths(String months) {
    return 'Best months: $months';
  }

  @override
  String get parkNotFound => 'This park isn\'t in Wildlog.';

  @override
  String get parkErrorCatalogUnavailable =>
      'Wildlog couldn\'t read its list of parks.';

  @override
  String get parkErrorCatalogCorrupted =>
      'Wildlog\'s list of parks is damaged.';

  @override
  String get parkErrorStorage =>
      'Your park statuses couldn\'t be read or saved on this device.';

  @override
  String get parkErrorCorruptedProgress =>
      'Your saved statuses couldn\'t be read. Setting a status saves them again.';

  @override
  String get parkMapSemanticLabel => 'Map of parks. Use the list to open one.';

  @override
  String get parkMapOffMap => 'Not on the map';

  @override
  String get parkOpenHint => 'Opens the park';

  @override
  String parkListSubtitle(String regions, String status) {
    return '$regions · $status';
  }

  @override
  String parksCountNumber(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString';
  }

  @override
  String parksCompletedOfTotal(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '/ $totalString';
  }

  @override
  String get parksCompletedCaption => 'parks completed';

  @override
  String parksCompletedSemanticLabel(int completed, int total) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$completedString of $totalString parks completed';
  }

  @override
  String get visitsSection => 'Your visits';

  @override
  String get visitsEmpty => 'No visits logged yet.';

  @override
  String get visitAddButton => 'Log a visit';

  @override
  String get visitNewTitle => 'New visit';

  @override
  String get visitEditTitle => 'Edit visit';

  @override
  String get visitArriveLabel => 'Arrive';

  @override
  String get visitLeaveLabel => 'Leave';

  @override
  String visitDate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String visitDates(DateTime first, DateTime last) {
    final intl.DateFormat firstDateFormat = intl.DateFormat.yMMMd(localeName);
    final String firstString = firstDateFormat.format(first);
    final intl.DateFormat lastDateFormat = intl.DateFormat.yMMMd(localeName);
    final String lastString = lastDateFormat.format(last);

    return '$firstString to $lastString';
  }

  @override
  String get visitDatesInvalid => 'The last day can\'t be before the first.';

  @override
  String get visitWithLabel => 'With';

  @override
  String get visitCompanionHint => 'Add a name';

  @override
  String get visitAddCompanion => 'Add person';

  @override
  String visitRemoveTooltip(String name) {
    return 'Remove $name';
  }

  @override
  String get visitStayedAtLabel => 'Stayed at';

  @override
  String get visitActivitiesLabel => 'Did';

  @override
  String get visitActivityHint => 'Add an activity';

  @override
  String get visitActivityLinkHint => 'AllTrails link (optional)';

  @override
  String get visitActivityLinkInvalid => 'That isn\'t an AllTrails link.';

  @override
  String get visitAddActivity => 'Add activity';

  @override
  String get visitRatingLabel => 'Rating';

  @override
  String visitRatingOption(int rating) {
    final intl.NumberFormat ratingNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String ratingString = ratingNumberFormat.format(rating);

    return '$ratingString of 5';
  }

  @override
  String get visitNotesLabel => 'Notes';

  @override
  String get visitAlbumLabel => 'Google Photos album link';

  @override
  String get visitAlbumInvalid => 'That isn\'t a Google Photos album link.';

  @override
  String get visitTextInvalid => 'This is too long.';

  @override
  String get visitStampLabel => 'Passport stamp';

  @override
  String get visitMagnetLabel => 'Magnet';

  @override
  String get visitSaveButton => 'Save';

  @override
  String get visitDeleteButton => 'Delete visit';

  @override
  String get visitDeleteTitle => 'Delete this visit?';

  @override
  String get visitDeleteMessage =>
      'Its notes, people and activities are deleted too.';

  @override
  String get visitCancelButton => 'Cancel';

  @override
  String get visitNotFound => 'This visit isn\'t in Wildlog.';

  @override
  String get visitErrorStorage =>
      'Your visits couldn\'t be read or saved on this device.';

  @override
  String get visitErrorCorrupted => 'Your saved visits couldn\'t be read.';

  @override
  String get visitOpenHint => 'Opens the visit';

  @override
  String visitWithNames(String names) {
    return 'With $names';
  }

  @override
  String get homeCountryLabel => 'Country';

  @override
  String get homeViewGlobe => 'Globe';

  @override
  String get parkGlobeSemanticLabel =>
      'Globe of parks. Use the list to open one.';

  @override
  String get parkGlobeUnavailable =>
      'The globe can\'t be shown on this device. The map and the list still work.';
}
