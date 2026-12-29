// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_ads/src/ad_gateways.dart' as _i146;
import 'package:app_ads/src/ad_types.dart' as _i832;
import 'package:app_ads/src/ads_service.dart' as _i464;
import 'package:app_ads/src/google_ads_sdk.dart' as _i993;
import 'package:app_core/app_core.dart' as _i130;
import 'package:injectable/injectable.dart' as _i526;

class AppAdsPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.lazySingleton<_i146.AdConsent>(() => _i993.UmpAdConsent());
    gh.lazySingleton<_i146.AdSdk>(() => const _i993.GoogleMobileAdsSdk());
    gh.lazySingleton<_i146.TrackingPermission>(
      () => _i993.AttTrackingPermission(),
    );
    gh.singleton<_i464.AdsService>(
      () => _i464.DefaultAdsService.start(
        gh<_i832.AdSettings>(),
        gh<_i832.AdUnits>(),
        gh<_i832.AdPolicy>(),
        gh<_i832.AdPlatform>(),
        gh<_i832.AdEnvironment>(),
        gh<_i146.AdEntitlement>(),
        gh<_i146.AdConsent>(),
        gh<_i146.TrackingPermission>(),
        gh<_i146.AdSdk>(),
        gh<_i130.AppLogger>(),
        gh<_i130.Clock>(),
      ),
    );
  }
}
