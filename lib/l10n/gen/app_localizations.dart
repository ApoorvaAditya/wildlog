import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Application name shown in the OS task switcher and browser tab.
  ///
  /// In en, this message translates to:
  /// **'Wildlog'**
  String get appTitle;

  /// Screen reader label for loading indicators.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingSemanticLabel;

  /// Button that retries a failed action.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retryButtonLabel;

  /// Button that puts away an alert that only tells something.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okButtonLabel;

  /// Button that takes over what was picked and closes the sheet, e.g. of a date.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButtonLabel;

  /// Title shown for an unknown route or deep link.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get notFoundTitle;

  /// Body text shown for an unknown route or deep link.
  ///
  /// In en, this message translates to:
  /// **'The page you\'re looking for doesn\'t exist.'**
  String get notFoundMessage;

  /// Button that navigates back to the home screen.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goHomeButtonLabel;

  /// Shown when app initialisation fails before the main UI can load.
  ///
  /// In en, this message translates to:
  /// **'The app couldn\'t start. Please close it and try again.'**
  String get startupErrorMessage;

  /// Shown in place of a part of the UI that failed to build (release builds replace the red error screen with it).
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on this screen. Go back and try again.'**
  String get errorScreenMessage;

  /// Shown when the device has no network connection.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Check your connection and try again.'**
  String get networkErrorNoConnection;

  /// Shown when a network request times out.
  ///
  /// In en, this message translates to:
  /// **'The request took too long. Please try again.'**
  String get networkErrorTimeout;

  /// Shown on HTTP 401.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get networkErrorUnauthorized;

  /// Shown on HTTP 403.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do that.'**
  String get networkErrorForbidden;

  /// Shown on HTTP 404.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find what you were looking for.'**
  String get networkErrorNotFound;

  /// Shown on other HTTP 4xx responses.
  ///
  /// In en, this message translates to:
  /// **'The request couldn\'t be completed.'**
  String get networkErrorRequestRejected;

  /// Shown on HTTP 5xx responses.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side. Please try again later.'**
  String get networkErrorServer;

  /// Shown when a response cannot be parsed.
  ///
  /// In en, this message translates to:
  /// **'We received an unexpected response. Please try again.'**
  String get networkErrorBadResponse;

  /// Shown when the app cancels a request.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get networkErrorCancelled;

  /// Shown when TLS certificate validation fails.
  ///
  /// In en, this message translates to:
  /// **'A secure connection couldn\'t be established.'**
  String get networkErrorBadCertificate;

  /// Shown for any other network error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get networkErrorUnexpected;

  /// This language's name written in itself (shown in the language picker).
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// Title of the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Tooltip and screen reader label for the settings button.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsOpenTooltip;

  /// Heading of the theme options.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeSection;

  /// Theme option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsThemeSystem;

  /// Light theme option.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// Dark theme option.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// Heading of the language options.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// Language option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// Shown when settings cannot be read or written.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your settings. Please try again.'**
  String get settingsErrorStorage;

  /// Shown when stored settings are invalid.
  ///
  /// In en, this message translates to:
  /// **'Your saved settings couldn\'t be read, so defaults are in use.'**
  String get settingsErrorCorruptedData;

  /// Section title on the settings screen for saved copies of data.
  ///
  /// In en, this message translates to:
  /// **'Offline data'**
  String get offlineDataSection;

  /// Explains what offline data is and what clearing it does.
  ///
  /// In en, this message translates to:
  /// **'Saved copies let the app show your last data when you have no connection. Clearing them frees space; the next time you\'re offline, that data won\'t be available.'**
  String get offlineDataDescription;

  /// Button that deletes every saved copy of fetched data.
  ///
  /// In en, this message translates to:
  /// **'Clear offline data'**
  String get offlineDataClearButton;

  /// Shown after the saved copies were deleted.
  ///
  /// In en, this message translates to:
  /// **'Offline data cleared.'**
  String get offlineDataCleared;

  /// Shown when some saved copies could not be deleted.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear all offline data. Please try again.'**
  String get offlineDataClearFailed;

  /// Park status: the user has seen what they wanted to see.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get parkStatusCompleted;

  /// Park status: visited and saw most of it.
  ///
  /// In en, this message translates to:
  /// **'Mostly complete'**
  String get parkStatusMostlyComplete;

  /// Park status: visited but wants to go back.
  ///
  /// In en, this message translates to:
  /// **'Need to go back'**
  String get parkStatusNeedToGoBack;

  /// Park status: not been there yet.
  ///
  /// In en, this message translates to:
  /// **'Not visited'**
  String get parkStatusNotVisited;

  /// Mostly complete, shortened to fit a quarter of a phone's width on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Mostly'**
  String get parkStatusMostlyCompleteShort;

  /// Need to go back, shortened to fit a quarter of a phone's width on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get parkStatusNeedToGoBackShort;

  /// Header of the status choices on a park page.
  ///
  /// In en, this message translates to:
  /// **'Your status'**
  String get parkStatusSection;

  /// When a park was established.
  ///
  /// In en, this message translates to:
  /// **'Established {year}'**
  String parkEstablished(DateTime year);

  /// The best months to visit a park, as a list of month names.
  ///
  /// In en, this message translates to:
  /// **'Best months: {months}'**
  String parkBestMonths(String months);

  /// Button that shows the rest of a park description.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get parkReadMore;

  /// Button that shortens a park description again.
  ///
  /// In en, this message translates to:
  /// **'Read less'**
  String get parkReadLess;

  /// Who took the picture of a park.
  ///
  /// In en, this message translates to:
  /// **'Photo: {credit}'**
  String parkPhotoCredit(String credit);

  /// Label under a number: the park's place in the user's ranking.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get parkFactRank;

  /// Label under a number: where the park comes in the order the user first visited their parks.
  ///
  /// In en, this message translates to:
  /// **'Visitation no.'**
  String get parkFactOrder;

  /// Label under the number of visits to a park.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get parkFactVisits;

  /// Label under the number of days spent in a park.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get parkFactDays;

  /// Shown when a link opens a park that is not in the park list.
  ///
  /// In en, this message translates to:
  /// **'This park isn\'t in Wildlog.'**
  String get parkNotFound;

  /// Error: the park data file could not be read.
  ///
  /// In en, this message translates to:
  /// **'Wildlog couldn\'t read its list of parks.'**
  String get parkErrorCatalogUnavailable;

  /// Error: the park data file holds no valid park.
  ///
  /// In en, this message translates to:
  /// **'Wildlog\'s list of parks is damaged.'**
  String get parkErrorCatalogCorrupted;

  /// Error: local storage failed.
  ///
  /// In en, this message translates to:
  /// **'Your park statuses couldn\'t be read or saved on this device.'**
  String get parkErrorStorage;

  /// Error: stored statuses are unreadable; the next save replaces them.
  ///
  /// In en, this message translates to:
  /// **'Your saved statuses couldn\'t be read. Setting a status saves them again.'**
  String get parkErrorCorruptedProgress;

  /// Screen reader text for the map, whose pins screen readers can't reach. The status cards above the map open lists of parks.
  ///
  /// In en, this message translates to:
  /// **'Map of parks. To open a park, use the status cards above the map.'**
  String get parkMapSemanticLabel;

  /// Header of the parks that no map shows.
  ///
  /// In en, this message translates to:
  /// **'Not on the map'**
  String get parkMapOffMap;

  /// Screen reader hint on a park row.
  ///
  /// In en, this message translates to:
  /// **'Opens the park'**
  String get parkOpenHint;

  /// Screen reader hint of a status's count on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Lists these parks'**
  String get parkStatusCardHint;

  /// In the list of parks with a status, when there are none.
  ///
  /// In en, this message translates to:
  /// **'No parks have this status.'**
  String get parkStatusListEmpty;

  /// Second line of a park in the list: its state codes and the user's status. The font draws the dot off centre; the no-break space after it evens the gaps.
  ///
  /// In en, this message translates to:
  /// **'{regions} ·  {status}'**
  String parkListSubtitle(String regions, String status);

  /// A big count of parks on the home screen.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String parksCountNumber(int count);

  /// After the big number of completed parks: out of how many.
  ///
  /// In en, this message translates to:
  /// **'/ {total}'**
  String parksCompletedOfTotal(int total);

  /// Header of the visits on a park page.
  ///
  /// In en, this message translates to:
  /// **'Your visits'**
  String get visitsSection;

  /// Shown on a park page with no visits.
  ///
  /// In en, this message translates to:
  /// **'No visits logged yet.'**
  String get visitsEmpty;

  /// Button that opens the form for a new visit.
  ///
  /// In en, this message translates to:
  /// **'Log a visit'**
  String get visitAddButton;

  /// Title of the form for a new visit.
  ///
  /// In en, this message translates to:
  /// **'Add visit'**
  String get visitNewTitle;

  /// Title of the form that changes a visit.
  ///
  /// In en, this message translates to:
  /// **'Edit visit'**
  String get visitEditTitle;

  /// Label of the first day of a visit.
  ///
  /// In en, this message translates to:
  /// **'Arrive'**
  String get visitArriveLabel;

  /// Label of the last day of a visit.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get visitLeaveLabel;

  /// A day of a visit.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String visitDate(DateTime date);

  /// The days of a visit that spans more than one day.
  ///
  /// In en, this message translates to:
  /// **'{first} to {last}'**
  String visitDates(DateTime first, DateTime last);

  /// Label of the people the user went with.
  ///
  /// In en, this message translates to:
  /// **'With'**
  String get visitWithLabel;

  /// Hint of the field to add a person.
  ///
  /// In en, this message translates to:
  /// **'Add a name'**
  String get visitCompanionHint;

  /// Button that adds the typed person.
  ///
  /// In en, this message translates to:
  /// **'Add person'**
  String get visitAddCompanion;

  /// Screen reader label to remove a person or activity.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}'**
  String visitRemoveTooltip(String name);

  /// Label of where the user stayed.
  ///
  /// In en, this message translates to:
  /// **'Stayed at'**
  String get visitStayedAtLabel;

  /// Label of the activities of a visit.
  ///
  /// In en, this message translates to:
  /// **'Did'**
  String get visitActivitiesLabel;

  /// Hint of the field to add an activity.
  ///
  /// In en, this message translates to:
  /// **'Add an activity'**
  String get visitActivityHint;

  /// Hint of the AllTrails link of a new activity.
  ///
  /// In en, this message translates to:
  /// **'AllTrails link'**
  String get visitActivityLinkHint;

  /// Error: the AllTrails link is not valid.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t an AllTrails link.'**
  String get visitActivityLinkInvalid;

  /// Button that adds the typed activity.
  ///
  /// In en, this message translates to:
  /// **'Add activity'**
  String get visitAddActivity;

  /// Label of the notes of a visit.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get visitNotesLabel;

  /// Label of the shared album link of a visit.
  ///
  /// In en, this message translates to:
  /// **'Google Photos album link'**
  String get visitAlbumLabel;

  /// Error: the album link is not valid.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t a Google Photos album link.'**
  String get visitAlbumInvalid;

  /// Error: a text field is longer than allowed.
  ///
  /// In en, this message translates to:
  /// **'This is too long.'**
  String get visitTextInvalid;

  /// Switch: the user got the passport stamp.
  ///
  /// In en, this message translates to:
  /// **'Passport stamp'**
  String get visitStampLabel;

  /// Switch: the user got a magnet.
  ///
  /// In en, this message translates to:
  /// **'Magnet'**
  String get visitMagnetLabel;

  /// Button that saves the visit.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get visitSaveButton;

  /// Button that deletes the visit.
  ///
  /// In en, this message translates to:
  /// **'Delete visit'**
  String get visitDeleteButton;

  /// Title of the confirmation before deleting a visit.
  ///
  /// In en, this message translates to:
  /// **'Delete this visit?'**
  String get visitDeleteTitle;

  /// Message of the confirmation before deleting a visit.
  ///
  /// In en, this message translates to:
  /// **'Its notes, people and activities are deleted too.'**
  String get visitDeleteMessage;

  /// Button that closes the confirmation without deleting.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get visitCancelButton;

  /// Shown when a link opens a visit that does not exist.
  ///
  /// In en, this message translates to:
  /// **'This visit isn\'t in Wildlog.'**
  String get visitNotFound;

  /// Error: local storage failed.
  ///
  /// In en, this message translates to:
  /// **'Your visits couldn\'t be read or saved on this device.'**
  String get visitErrorStorage;

  /// Error: stored visits are unreadable.
  ///
  /// In en, this message translates to:
  /// **'Your saved visits couldn\'t be read.'**
  String get visitErrorCorrupted;

  /// Screen reader hint on a visit row.
  ///
  /// In en, this message translates to:
  /// **'Opens the visit'**
  String get visitOpenHint;

  /// Who the user went with, on a visit row.
  ///
  /// In en, this message translates to:
  /// **'With {names}'**
  String visitWithNames(String names);

  /// Screen reader label of the choice of country on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get homeCountryLabel;

  /// A big number in the totals.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String statsNumber(int count);

  /// A distance in the totals, in miles or kilometers.
  ///
  /// In en, this message translates to:
  /// **'{value}'**
  String statsDistanceNumber(double value);

  /// Label under the number of visits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{visit} other{visits}}'**
  String statsVisitsLabel(int count);

  /// Label under the number of days spent on visits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day in parks} other{days in parks}}'**
  String statsDaysLabel(int count);

  /// Label under the number of nights spent on visits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{night} other{nights}}'**
  String statsNightsLabel(int count);

  /// Label under the number of passport stamps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{passport stamp} other{passport stamps}}'**
  String statsStampsLabel(int count);

  /// Label under the number of magnets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{magnet} other{magnets}}'**
  String statsMagnetsLabel(int count);

  /// Label under the number of hikes with stats from a GPX file.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{hike recorded} other{hikes recorded}}'**
  String statsHikesLabel(int count);

  /// Label under the miles of the recorded hikes.
  ///
  /// In en, this message translates to:
  /// **'miles hiked'**
  String get statsMilesLabel;

  /// Label under the kilometers of the recorded hikes.
  ///
  /// In en, this message translates to:
  /// **'km hiked'**
  String get statsKilometersLabel;

  /// Label under the feet climbed on the recorded hikes.
  ///
  /// In en, this message translates to:
  /// **'feet climbed'**
  String get statsFeetLabel;

  /// Label under the meters climbed on the recorded hikes.
  ///
  /// In en, this message translates to:
  /// **'meters climbed'**
  String get statsMetersLabel;

  /// Header of the milestones in the stats.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get statsMilestonesSection;

  /// A milestone: this many parks visited.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{First park} other{{count} parks}}'**
  String statsMilestoneParks(int count);

  /// A milestone: every park of the country visited.
  ///
  /// In en, this message translates to:
  /// **'All {count} parks'**
  String statsMilestoneEveryPark(int count);

  /// A milestone: every park of the 48 bordering US states visited.
  ///
  /// In en, this message translates to:
  /// **'Lower 48 complete'**
  String get statsMilestoneLower48;

  /// A milestone: every park of Alaska visited.
  ///
  /// In en, this message translates to:
  /// **'Alaska complete'**
  String get statsMilestoneAlaska;

  /// A milestone: every park of Hawaii, American Samoa and the US Virgin Islands visited.
  ///
  /// In en, this message translates to:
  /// **'Islands complete'**
  String get statsMilestoneIslands;

  /// A milestone: every park of the country marked completed.
  ///
  /// In en, this message translates to:
  /// **'All {count} completed'**
  String statsMilestoneEveryParkCompleted(int count);

  /// A milestone: this many passport stamps.
  ///
  /// In en, this message translates to:
  /// **'{count} stamps'**
  String statsMilestoneStamps(int count);

  /// A milestone: this many magnets.
  ///
  /// In en, this message translates to:
  /// **'{count} magnets'**
  String statsMilestoneMagnets(int count);

  /// A milestone: this many nights on visits.
  ///
  /// In en, this message translates to:
  /// **'{count} nights'**
  String statsMilestoneNights(int count);

  /// Under a milestone not reached yet: how many are left.
  ///
  /// In en, this message translates to:
  /// **'{count} to go'**
  String statsMilestoneToGo(int count);

  /// Under a milestone the user has reached.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get statsMilestoneEarned;

  /// Header of the years in the stats.
  ///
  /// In en, this message translates to:
  /// **'Year by year'**
  String get statsYearsSection;

  /// A year in the stats.
  ///
  /// In en, this message translates to:
  /// **'{year}'**
  String statsYearHeading(int year);

  /// Below the number of parks first visited in that year.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{new park} other{new parks}}'**
  String statsYearNewParksLabel(int count);

  /// Shown in place of the years when there are no visits.
  ///
  /// In en, this message translates to:
  /// **'Log a visit and its year shows here.'**
  String get statsNoVisits;

  /// Lettering around the top of the round postmark in the stats. Drawn in capitals.
  ///
  /// In en, this message translates to:
  /// **'National parks'**
  String get statsPassportTitle;

  /// Lettering around the bottom of the postmark: the year of the first visit. Drawn in capitals.
  ///
  /// In en, this message translates to:
  /// **'Since {year}'**
  String statsPassportSince(int year);

  /// Short word under the number of days, inside the postmark.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String statsPassportDays(int count);

  /// Short word under the number of passport stamps, inside its ink stamp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{stamp} other{stamps}}'**
  String statsPassportStamps(int count);

  /// What screen readers say for the postmark.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}} in national parks since {year}'**
  String statsPassportDaysSince(int count, int year);

  /// On the tile after a year's photo stamps: how many more new parks there are.
  ///
  /// In en, this message translates to:
  /// **'+{count}'**
  String statsYearMore(int count);

  /// On the tile that opens all of a year's new parks.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get statsYearSeeAll;

  /// What screen readers say for the tile that opens a year.
  ///
  /// In en, this message translates to:
  /// **'See all {count} new parks of {year}'**
  String statsYearSeeAllLabel(int count, int year);

  /// Folds the opened year again.
  ///
  /// In en, this message translates to:
  /// **'Hide the new parks'**
  String get statsYearHide;

  /// Button that shares the map as a picture.
  ///
  /// In en, this message translates to:
  /// **'Share map'**
  String get statsShareMap;

  /// Text shared beside the picture of the map.
  ///
  /// In en, this message translates to:
  /// **'{visited} of {total} parks, logged with Wildlog'**
  String statsShareText(int visited, int total);

  /// Shown when the map could not be shared.
  ///
  /// In en, this message translates to:
  /// **'Sharing isn\'t available here.'**
  String get statsShareUnavailable;

  /// Big line on the shared picture: parks visited of all parks.
  ///
  /// In en, this message translates to:
  /// **'{visited} of {total} parks'**
  String statsPosterParksVisited(int visited, int total);

  /// Under the big count of parks visited.
  ///
  /// In en, this message translates to:
  /// **'parks visited'**
  String get parksVisitedCaption;

  /// Screen reader text for the number of parks visited.
  ///
  /// In en, this message translates to:
  /// **'{visited} of {total} parks visited, {share}'**
  String parksVisitedSemanticLabel(int visited, int total, double share);

  /// A status's share of all parks, as a percentage.
  ///
  /// In en, this message translates to:
  /// **'{share}'**
  String parksShare(double share);

  /// Screen reader text for a status's count, e.g. "Completed: 12, 18%".
  ///
  /// In en, this message translates to:
  /// **'{status}: {count}, {share}'**
  String parkStatusCountShare(String status, int count, double share);

  /// Tab of the bottom bar: the map, counts and stats.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get tabMap;

  /// Tab of the bottom bar: the parks in the user's order.
  ///
  /// In en, this message translates to:
  /// **'Ranking'**
  String get tabRanking;

  /// Heading of the sheet that asks which park a new visit is to.
  ///
  /// In en, this message translates to:
  /// **'Which park did you visit?'**
  String get parkPickerTitle;

  /// Label of the search field in the park picker.
  ///
  /// In en, this message translates to:
  /// **'Search parks'**
  String get parkPickerSearch;

  /// Shown in the park picker when the search matches nothing.
  ///
  /// In en, this message translates to:
  /// **'No park has that name.'**
  String get parkPickerEmpty;

  /// Heading of the stats on the map screen.
  ///
  /// In en, this message translates to:
  /// **'Your stats'**
  String get statsSection;

  /// Tab of the bottom bar: the days of the visits.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get tabCalendar;

  /// Title of a month on the calendar.
  ///
  /// In en, this message translates to:
  /// **'{month}'**
  String calendarMonth(DateTime month);

  /// Screen reader title of a month without visits.
  ///
  /// In en, this message translates to:
  /// **'{month}, no visits'**
  String calendarMonthEmpty(String month);

  /// One-letter heading of a weekday column.
  ///
  /// In en, this message translates to:
  /// **'{day}'**
  String calendarWeekday(DateTime day);

  /// A day of the calendar in full.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String calendarDate(DateTime date);

  /// Screen reader label of a day with visits.
  ///
  /// In en, this message translates to:
  /// **'{date}: {parks}'**
  String calendarDayVisits(String date, String parks);

  /// Screen reader label of the current day.
  ///
  /// In en, this message translates to:
  /// **'Today, {day}'**
  String calendarToday(String day);

  /// On a day with more parks than it shows bars for: how many more.
  ///
  /// In en, this message translates to:
  /// **'+{count}'**
  String calendarMoreParks(int count);

  /// Screen reader label of the control that chooses the calendar's year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get calendarYearLabel;

  /// Shown on the calendar for a year without visits.
  ///
  /// In en, this message translates to:
  /// **'No visits logged in {year}.'**
  String calendarNoVisits(String year);

  /// Heading above the parks the user has been to, in their order
  ///
  /// In en, this message translates to:
  /// **'Your ranking'**
  String get rankingYourTitle;

  /// Shown while the user has been to no park
  ///
  /// In en, this message translates to:
  /// **'Parks you\'ve been to show up here. Set a park\'s status or log a visit to add one.'**
  String get rankingEmpty;

  /// Button of the closed lock on the ranking: after it, the parks can be dragged
  ///
  /// In en, this message translates to:
  /// **'Unlock to change the order'**
  String get rankingUnlock;

  /// Button of the open lock on the ranking: after it, the parks can no longer be dragged
  ///
  /// In en, this message translates to:
  /// **'Lock the order'**
  String get rankingLock;

  /// The number of a park's place in the ranking
  ///
  /// In en, this message translates to:
  /// **'{rank}'**
  String rankingRankNumber(int rank);

  /// Screen reader text of a park's place in the ranking
  ///
  /// In en, this message translates to:
  /// **'Rank {rank}'**
  String rankingRankLabel(int rank);

  /// Second line of a park in the ranking: its states, the visits logged there and the days they add up to. The no-break space after each dot evens the gaps
  ///
  /// In en, this message translates to:
  /// **'{regions} ·  {visits, plural, =1{1 visit} other{{visits} visits}} ·  {days, plural, =1{1 day} other{{days} days}}'**
  String rankingRowVisits(String regions, int visits, int days);

  /// The ranking could not be read or written
  ///
  /// In en, this message translates to:
  /// **'Wildlog couldn\'t read or save your ranking.'**
  String get rankingErrorStorage;

  /// The stored ranking is not understandable
  ///
  /// In en, this message translates to:
  /// **'Your saved ranking couldn\'t be read. Your next change replaces it.'**
  String get rankingErrorCorrupted;

  /// Script lettering beside a park's name, as on old park signs. Part of the official name, so English in every language.
  ///
  /// In en, this message translates to:
  /// **'National Park'**
  String get parkDesignationNationalPark;

  /// A park's official name, read out as the heading of its page. Part of the name, so English in every language, like the park names.
  ///
  /// In en, this message translates to:
  /// **'{name} National Park'**
  String parkDesignationNationalParkName(String name);

  /// Script lettering beside a park's name, as on old park signs. Part of the official name, so English in every language.
  ///
  /// In en, this message translates to:
  /// **'National Park & Preserve'**
  String get parkDesignationPreserve;

  /// A park's official name, read out as the heading of its page. Part of the name, so English in every language, like the park names.
  ///
  /// In en, this message translates to:
  /// **'{name} National Park & Preserve'**
  String parkDesignationPreserveName(String name);

  /// Script lettering beside a park's name, as on old park signs. Part of the official name, so English in every language.
  ///
  /// In en, this message translates to:
  /// **'National Park of'**
  String get parkDesignationOf;

  /// A park's official name, read out as the heading of its page. Part of the name, so English in every language, like the park names.
  ///
  /// In en, this message translates to:
  /// **'National Park of {name}'**
  String parkDesignationOfName(String name);

  /// Script lettering beside a park's name, as on old park signs. Part of the official name, so English in every language.
  ///
  /// In en, this message translates to:
  /// **'National and State Parks'**
  String get parkDesignationStateParks;

  /// A park's official name, read out as the heading of its page. Part of the name, so English in every language, like the park names.
  ///
  /// In en, this message translates to:
  /// **'{name} National and State Parks'**
  String parkDesignationStateParksName(String name);

  /// Script lettering beside a park's name, as on old park signs. Part of the official name, so English in every language.
  ///
  /// In en, this message translates to:
  /// **'National Park Reserve'**
  String get parkDesignationReserve;

  /// A park's official name, read out as the heading of its page. Part of the name, so English in every language, like the park names.
  ///
  /// In en, this message translates to:
  /// **'{name} National Park Reserve'**
  String parkDesignationReserveName(String name);

  /// Script lettering beside a park's name, as on old park signs. Part of the official name, so English in every language.
  ///
  /// In en, this message translates to:
  /// **'National Park and Reserve'**
  String get parkDesignationAndReserve;

  /// A park's official name, read out as the heading of its page. Part of the name, so English in every language, like the park names.
  ///
  /// In en, this message translates to:
  /// **'{name} National Park and Reserve'**
  String parkDesignationAndReserveName(String name);

  /// Heading of the park's name on the visit permit.
  ///
  /// In en, this message translates to:
  /// **'Park'**
  String get ticketParkLabel;

  /// Screen reader label of a day on the visit permit, such as "Arrive, Dec 30, 2026".
  ///
  /// In en, this message translates to:
  /// **'{label}, {date}'**
  String ticketDateButton(String label, String date);

  /// Name of the small map of Alaska.
  ///
  /// In en, this message translates to:
  /// **'Alaska'**
  String get parkMapRegionAlaska;

  /// Name of the small map of Hawaii.
  ///
  /// In en, this message translates to:
  /// **'Hawaii'**
  String get parkMapRegionHawaii;

  /// Name of the small map of American Samoa.
  ///
  /// In en, this message translates to:
  /// **'American Samoa'**
  String get parkMapRegionAmericanSamoa;

  /// Name of the small map of the US Virgin Islands.
  ///
  /// In en, this message translates to:
  /// **'Virgin Islands'**
  String get parkMapRegionVirginIslands;

  /// Under a small map, e.g. of Alaska: the parks visited there of all parks there, and their share.
  ///
  /// In en, this message translates to:
  /// **'{visited}/{total} · {share}'**
  String parkMapRegionVisited(int visited, int total, double share);

  /// Screen reader text for a small map, e.g. "Alaska: 2 of 8 parks visited, 25%".
  ///
  /// In en, this message translates to:
  /// **'{region}: {visited} of {total} {total, plural, =1{park} other{parks}} visited, {share}'**
  String parkMapRegionLabel(
    String region,
    int visited,
    int total,
    double share,
  );

  /// Screen reader action on a small map: opens one of its parks.
  ///
  /// In en, this message translates to:
  /// **'Open {park}'**
  String parkMapOpenPark(String park);

  /// Label of what the user still wants to do at a park they visited.
  ///
  /// In en, this message translates to:
  /// **'Next time'**
  String get planNextTime;

  /// Label of what the user wants to see at a park not visited yet.
  ///
  /// In en, this message translates to:
  /// **'To see'**
  String get planToSee;

  /// Shown while a visited park has no plan.
  ///
  /// In en, this message translates to:
  /// **'Add what to do next time'**
  String get planNextTimePrompt;

  /// Shown while a park not visited yet has no plan.
  ///
  /// In en, this message translates to:
  /// **'Add what you want to see'**
  String get planToSeePrompt;

  /// Screen reader hint on the plan of a park.
  ///
  /// In en, this message translates to:
  /// **'Edits your plan'**
  String get planEditHint;

  /// Error: local storage failed.
  ///
  /// In en, this message translates to:
  /// **'Your plans couldn\'t be read or saved on this device.'**
  String get planErrorStorage;

  /// Error: stored plans are unreadable.
  ///
  /// In en, this message translates to:
  /// **'Your saved plans couldn\'t be read.'**
  String get planErrorCorrupted;

  /// The day of a one-day visit, without the year.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String trailDay(DateTime date);

  /// The days of a visit that spans two months, without years.
  ///
  /// In en, this message translates to:
  /// **'{first} – {last}'**
  String trailRange(DateTime first, DateTime last);

  /// The days of a visit within one month. Use the pair that reads right: month first or month last.
  ///
  /// In en, this message translates to:
  /// **'{first} – {lastDay}'**
  String trailSameMonth(
    DateTime first,
    DateTime lastDay,
    DateTime firstDay,
    DateTime last,
  );

  /// The years of a visit over New Year.
  ///
  /// In en, this message translates to:
  /// **'{first}–{last}'**
  String trailYears(String first, String last);

  /// How long a visit was.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String trailDayCount(int count);

  /// The year of a visit and how long it was.
  ///
  /// In en, this message translates to:
  /// **'{years}  •  {days}'**
  String trailYearAndDays(String years, String days);

  /// Where the user stayed on a visit.
  ///
  /// In en, this message translates to:
  /// **'Stayed at {place}'**
  String trailStayedAt(String place);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
