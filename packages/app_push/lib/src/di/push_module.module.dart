// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_push/src/push_registration.dart' as _i714;
import 'package:app_push/src/push_service.dart' as _i631;
import 'package:app_push/src/push_types.dart' as _i880;
import 'package:injectable/injectable.dart' as _i526;

class AppPushPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.lazySingleton<_i714.PushRegistration>(
      () => _i714.DefaultPushRegistration(
        gh<_i631.PushService>(),
        gh<_i631.PushTokenRegistrar>(),
        gh<_i880.PushDevice>(),
        gh<_i130.AppLogger>(),
      ),
    );
  }
}
