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
  String get okButtonLabel => 'OK';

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
  String get parkStatusCompleted => 'Completed';

  @override
  String get parkStatusMostlyComplete => 'Mostly complete';

  @override
  String get parkStatusNeedToGoBack => 'Need to go back';

  @override
  String get parkStatusNotVisited => 'Not visited';

  @override
  String get parkStatusMostlyCompleteShort => 'Mostly';

  @override
  String get parkStatusNeedToGoBackShort => 'Go back';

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
  String get parkReadMore => 'Read more';

  @override
  String get parkReadLess => 'Read less';

  @override
  String parkPhotoCredit(String credit) {
    return 'Photo: $credit';
  }

  @override
  String get parkFactRank => 'Rank';

  @override
  String get parkFactOrder => 'Visitation no.';

  @override
  String get parkFactVisits => 'Visits';

  @override
  String get parkFactDays => 'Days';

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
  String get parkMapSemanticLabel =>
      'Map of parks. To open a park, use the status cards above the map.';

  @override
  String get parkMapOffMap => 'Not on the map';

  @override
  String get parkOpenHint => 'Opens the park';

  @override
  String get parkStatusCardHint => 'Lists these parks';

  @override
  String get parkStatusListEmpty => 'No parks have this status.';

  @override
  String parkListSubtitle(String regions, String status) {
    return '$regions ·  $status';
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
  String get visitsSection => 'Your visits';

  @override
  String get visitsEmpty => 'No visits logged yet.';

  @override
  String get visitAddButton => 'Log a visit';

  @override
  String get visitNewTitle => 'Add visit';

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
  String get visitActivityLinkHint => 'AllTrails link';

  @override
  String get visitActivityLinkInvalid => 'That isn\'t an AllTrails link.';

  @override
  String get visitAddActivity => 'Add activity';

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
  String statsNumber(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString';
  }

  @override
  String statsDistanceNumber(double value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String statsVisitsLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'visits',
      one: 'visit',
    );
    return '$_temp0';
  }

  @override
  String statsDaysLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days in parks',
      one: 'day in parks',
    );
    return '$_temp0';
  }

  @override
  String statsNightsLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nights',
      one: 'night',
    );
    return '$_temp0';
  }

  @override
  String statsStampsLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passport stamps',
      one: 'passport stamp',
    );
    return '$_temp0';
  }

  @override
  String statsMagnetsLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'magnets',
      one: 'magnet',
    );
    return '$_temp0';
  }

  @override
  String statsHikesLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hikes recorded',
      one: 'hike recorded',
    );
    return '$_temp0';
  }

  @override
  String get statsMilesLabel => 'miles hiked';

  @override
  String get statsKilometersLabel => 'km hiked';

  @override
  String get statsFeetLabel => 'feet climbed';

  @override
  String get statsMetersLabel => 'meters climbed';

  @override
  String get statsMilestonesSection => 'Milestones';

  @override
  String statsMilestoneParks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString parks',
      one: 'First park',
    );
    return '$_temp0';
  }

  @override
  String statsMilestoneEveryPark(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'All $countString parks';
  }

  @override
  String get statsMilestoneLower48 => 'Lower 48 complete';

  @override
  String get statsMilestoneAlaska => 'Alaska complete';

  @override
  String get statsMilestoneIslands => 'Islands complete';

  @override
  String statsMilestoneEveryParkCompleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'All $countString completed';
  }

  @override
  String statsMilestoneStamps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString stamps';
  }

  @override
  String statsMilestoneMagnets(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString magnets';
  }

  @override
  String statsMilestoneNights(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString nights';
  }

  @override
  String statsMilestoneToGo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString to go';
  }

  @override
  String get statsMilestoneEarned => 'Earned';

  @override
  String get statsYearsSection => 'Year by year';

  @override
  String statsYearHeading(int year) {
    return '$year';
  }

  @override
  String statsYearNewParksLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'new parks',
      one: 'new park',
    );
    return '$_temp0';
  }

  @override
  String get statsNoVisits => 'Log a visit and its year shows here.';

  @override
  String get statsPassportTitle => 'National parks';

  @override
  String statsPassportSince(int year) {
    return 'Since $year';
  }

  @override
  String statsPassportDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String statsPassportStamps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'stamps',
      one: 'stamp',
    );
    return '$_temp0';
  }

  @override
  String statsPassportDaysSince(int count, int year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days',
      one: '1 day',
    );
    return '$_temp0 in national parks since $year';
  }

  @override
  String statsYearMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString';
  }

  @override
  String get statsYearSeeAll => 'See all';

  @override
  String statsYearSeeAllLabel(int count, int year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'See all $countString new parks of $year';
  }

  @override
  String get statsYearHide => 'Hide the new parks';

  @override
  String get statsShareMap => 'Share map';

  @override
  String statsShareText(int visited, int total) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$visitedString of $totalString parks, logged with Wildlog';
  }

  @override
  String get statsShareUnavailable => 'Sharing isn\'t available here.';

  @override
  String statsPosterParksVisited(int visited, int total) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$visitedString of $totalString parks';
  }

  @override
  String get parksVisitedCaption => 'parks visited';

  @override
  String parksVisitedSemanticLabel(int visited, int total, double share) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$visitedString of $totalString parks visited, $shareString';
  }

  @override
  String parksShare(double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$shareString';
  }

  @override
  String parkStatusCountShare(String status, int count, double share) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$status: $countString, $shareString';
  }

  @override
  String get tabMap => 'Map';

  @override
  String get tabRanking => 'Ranking';

  @override
  String get parkPickerTitle => 'Which park did you visit?';

  @override
  String get parkPickerSearch => 'Search parks';

  @override
  String get parkPickerEmpty => 'No park has that name.';

  @override
  String get statsSection => 'Your stats';

  @override
  String get tabCalendar => 'Calendar';

  @override
  String calendarMonth(DateTime month) {
    final intl.DateFormat monthDateFormat = intl.DateFormat.yMMMM(localeName);
    final String monthString = monthDateFormat.format(month);

    return '$monthString';
  }

  @override
  String calendarMonthEmpty(String month) {
    return '$month, no visits';
  }

  @override
  String calendarWeekday(DateTime day) {
    final intl.DateFormat dayDateFormat = intl.DateFormat('EEEEE', localeName);
    final String dayString = dayDateFormat.format(day);

    return '$dayString';
  }

  @override
  String calendarDate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String calendarDayVisits(String date, String parks) {
    return '$date: $parks';
  }

  @override
  String calendarToday(String day) {
    return 'Today, $day';
  }

  @override
  String calendarMoreParks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString';
  }

  @override
  String get calendarYearLabel => 'Year';

  @override
  String calendarNoVisits(String year) {
    return 'No visits logged in $year.';
  }

  @override
  String get rankingYourTitle => 'Your ranking';

  @override
  String get rankingEmpty =>
      'Parks you\'ve been to show up here. Set a park\'s status or log a visit to add one.';

  @override
  String get rankingUnlock => 'Unlock to change the order';

  @override
  String get rankingLock => 'Lock the order';

  @override
  String rankingRankNumber(int rank) {
    final intl.NumberFormat rankNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rankString = rankNumberFormat.format(rank);

    return '$rankString';
  }

  @override
  String rankingRankLabel(int rank) {
    final intl.NumberFormat rankNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rankString = rankNumberFormat.format(rank);

    return 'Rank $rankString';
  }

  @override
  String rankingRowVisits(String regions, int visits, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      visits,
      locale: localeName,
      other: '$visits visits',
      one: '1 visit',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$regions ·  $_temp0 ·  $_temp1';
  }

  @override
  String get rankingErrorStorage =>
      'Wildlog couldn\'t read or save your ranking.';

  @override
  String get rankingErrorCorrupted =>
      'Your saved ranking couldn\'t be read. Your next change replaces it.';

  @override
  String get parkDesignationNationalPark => 'National Park';

  @override
  String parkDesignationNationalParkName(String name) {
    return '$name National Park';
  }

  @override
  String get parkDesignationPreserve => 'National Park & Preserve';

  @override
  String parkDesignationPreserveName(String name) {
    return '$name National Park & Preserve';
  }

  @override
  String get parkDesignationOf => 'National Park of';

  @override
  String parkDesignationOfName(String name) {
    return 'National Park of $name';
  }

  @override
  String get parkDesignationStateParks => 'National and State Parks';

  @override
  String parkDesignationStateParksName(String name) {
    return '$name National and State Parks';
  }

  @override
  String get parkDesignationReserve => 'National Park Reserve';

  @override
  String parkDesignationReserveName(String name) {
    return '$name National Park Reserve';
  }

  @override
  String get parkDesignationAndReserve => 'National Park and Reserve';

  @override
  String parkDesignationAndReserveName(String name) {
    return '$name National Park and Reserve';
  }

  @override
  String get ticketParkLabel => 'Park';

  @override
  String ticketDateButton(String label, String date) {
    return '$label, $date';
  }

  @override
  String get parkMapRegionAlaska => 'Alaska';

  @override
  String get parkMapRegionHawaii => 'Hawaii';

  @override
  String get parkMapRegionAmericanSamoa => 'American Samoa';

  @override
  String get parkMapRegionVirginIslands => 'Virgin Islands';

  @override
  String parkMapRegionVisited(int visited, int total, double share) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$visitedString/$totalString · $shareString';
  }

  @override
  String parkMapRegionLabel(
    String region,
    int visited,
    int total,
    double share,
  ) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'parks',
      one: 'park',
    );
    return '$region: $visitedString of $totalString $_temp0 visited, $shareString';
  }

  @override
  String parkMapOpenPark(String park) {
    return 'Open $park';
  }

  @override
  String get planNextTime => 'Next time';

  @override
  String get planToSee => 'To see';

  @override
  String get planNextTimePrompt => 'Add what to do next time';

  @override
  String get planToSeePrompt => 'Add what you want to see';

  @override
  String get planEditHint => 'Edits your plan';

  @override
  String get planErrorStorage =>
      'Your plans couldn\'t be read or saved on this device.';

  @override
  String get planErrorCorrupted => 'Your saved plans couldn\'t be read.';

  @override
  String trailDay(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String trailRange(DateTime first, DateTime last) {
    final intl.DateFormat firstDateFormat = intl.DateFormat.MMMd(localeName);
    final String firstString = firstDateFormat.format(first);
    final intl.DateFormat lastDateFormat = intl.DateFormat.MMMd(localeName);
    final String lastString = lastDateFormat.format(last);

    return '$firstString – $lastString';
  }

  @override
  String trailSameMonth(
    DateTime first,
    DateTime lastDay,
    DateTime firstDay,
    DateTime last,
  ) {
    final intl.DateFormat firstDateFormat = intl.DateFormat.MMMd(localeName);
    final String firstString = firstDateFormat.format(first);
    final intl.DateFormat lastDayDateFormat = intl.DateFormat.d(localeName);
    final String lastDayString = lastDayDateFormat.format(lastDay);
    final intl.DateFormat firstDayDateFormat = intl.DateFormat.d(localeName);
    final String firstDayString = firstDayDateFormat.format(firstDay);
    final intl.DateFormat lastDateFormat = intl.DateFormat.MMMd(localeName);
    final String lastString = lastDateFormat.format(last);

    return '$firstString – $lastDayString';
  }

  @override
  String trailYears(String first, String last) {
    return '$first–$last';
  }

  @override
  String trailDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String trailYearAndDays(String years, String days) {
    return '$years  •  $days';
  }

  @override
  String trailStayedAt(String place) {
    return 'Stayed at $place';
  }
}
