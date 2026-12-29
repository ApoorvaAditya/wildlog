// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_privacy/src/account_deletion.dart' as _i145;
import 'package:app_privacy/src/consent.dart' as _i941;
import 'package:app_privacy/src/consent_service.dart' as _i83;
import 'package:app_privacy/src/di/privacy_module.dart' as _i26;
import 'package:injectable/injectable.dart' as _i526;

class AppPrivacyPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final privacyStorageModule = _$PrivacyStorageModule();
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () =>
          privacyStorageModule.openConsent(gh<_i130.KeyValueStorageFactory>()),
      instanceName: 'privacy_consent',
      preResolve: true,
    );
    await gh.singletonAsync<_i83.ConsentService>(
      () => _i83.StoredConsentService.start(
        gh<_i130.KeyValueStorage>(instanceName: 'privacy_consent'),
        gh<_i941.ConsentPolicy>(),
        gh<_i130.AppLogger>(),
        gh<_i130.Clock>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i145.AccountDeletionFlow>(
      () => _i145.DefaultAccountDeletionFlow(
        gh<_i145.RemoteAccountDeleter>(),
        gh<_i130.LocalDataEraser>(),
        gh<_i130.AppLogger>(),
      ),
    );
  }
}

class _$PrivacyStorageModule extends _i26.PrivacyStorageModule {}
