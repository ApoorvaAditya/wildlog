// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_notifications/src/local_notification_service.dart' as _i783;
import 'package:app_notifications/src/notification_service.dart' as _i696;
import 'package:app_notifications/src/notification_settings.dart' as _i371;
import 'package:injectable/injectable.dart' as _i526;

class AppNotificationsPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    await gh.singletonAsync<_i696.NotificationService>(
      () => _i783.LocalNotificationService.start(
        gh<_i371.NotificationSettings>(),
      ),
      preResolve: true,
    );
  }
}
