import 'package:app_core/app_core.dart';
import 'package:app_desktop_update/src/desktop_update_checker.dart';
import 'package:app_desktop_update/src/desktop_update_types.dart';
import 'package:app_desktop_update/src/update_feed.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppDesktopUpdatePackageModule`. It needs the app's `AppInfo` and an
/// app-registered `DesktopUpdateSettings`, so list it in
/// `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initDesktopUpdatePackage() {}

/// Registers the update checker and what it uses.
@module
abstract class DesktopUpdateModule {
  /// Fetches the feed over HTTPS.
  @lazySingleton
  UpdateFeedSource updateFeedSource() => HttpUpdateFeedSource(http.Client());

  /// Opens download pages in the browser.
  @lazySingleton
  DownloadOpener downloadOpener() => const UrlLauncherDownloadOpener();

  /// The checker for the platform the app is running on.
  @lazySingleton
  DesktopUpdateChecker desktopUpdateChecker(
    DesktopUpdateSettings settings,
    AppInfo appInfo,
    UpdateFeedSource source,
    DownloadOpener opener,
  ) => FeedDesktopUpdateChecker(
    settings.feedUrl,
    DesktopPlatform.fromTarget(defaultTargetPlatform),
    appInfo,
    source,
    opener,
  );
}
