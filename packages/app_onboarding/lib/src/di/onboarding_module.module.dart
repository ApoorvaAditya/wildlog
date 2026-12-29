// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_onboarding/src/di/onboarding_module.dart' as _i99;
import 'package:app_onboarding/src/onboarding_service.dart' as _i29;
import 'package:app_onboarding/src/onboarding_types.dart' as _i1028;
import 'package:injectable/injectable.dart' as _i526;

class AppOnboardingPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final onboardingStorageModule = _$OnboardingStorageModule();
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => onboardingStorageModule.openProgress(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'onboarding_progress',
      preResolve: true,
    );
    await gh.singletonAsync<_i29.OnboardingService>(
      () => _i29.StoredOnboardingService.start(
        gh<_i130.KeyValueStorage>(instanceName: 'onboarding_progress'),
        gh<_i1028.OnboardingFlow>(),
        gh<_i130.AppLogger>(),
      ),
      preResolve: true,
    );
  }
}

class _$OnboardingStorageModule extends _i99.OnboardingStorageModule {}
