// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_desktop_update/src/desktop_update_checker.dart' as _i384;
import 'package:app_desktop_update/src/desktop_update_types.dart' as _i268;
import 'package:app_desktop_update/src/di/desktop_update_module.dart' as _i719;
import 'package:app_desktop_update/src/update_feed.dart' as _i313;
import 'package:injectable/injectable.dart' as _i526;

class AppDesktopUpdatePackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final desktopUpdateModule = _$DesktopUpdateModule();
    gh.lazySingleton<_i313.UpdateFeedSource>(
      () => desktopUpdateModule.updateFeedSource(),
    );
    gh.lazySingleton<_i384.DownloadOpener>(
      () => desktopUpdateModule.downloadOpener(),
    );
    gh.lazySingleton<_i384.DesktopUpdateChecker>(
      () => desktopUpdateModule.desktopUpdateChecker(
        gh<_i268.DesktopUpdateSettings>(),
        gh<_i130.AppInfo>(),
        gh<_i313.UpdateFeedSource>(),
        gh<_i384.DownloadOpener>(),
      ),
    );
  }
}

class _$DesktopUpdateModule extends _i719.DesktopUpdateModule {}
