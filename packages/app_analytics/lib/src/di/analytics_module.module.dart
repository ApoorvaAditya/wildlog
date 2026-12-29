// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_analytics/src/analytics_service.dart' as _i485;
import 'package:app_analytics/src/logging_analytics.dart' as _i901;
import 'package:app_analytics/src/no_op_analytics.dart' as _i257;
import 'package:app_core/app_core.dart' as _i130;
import 'package:injectable/injectable.dart' as _i526;

const String _development = 'development';
const String _staging = 'staging';
const String _production = 'production';

class AppAnalyticsPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i485.AnalyticsService>(
      () => _i901.LoggingAnalytics(gh<_i130.AppLogger>()),
      registerFor: {_development},
    );
    gh.factory<_i485.AnalyticsService>(
      () => const _i257.NoOpAnalytics(),
      registerFor: {_staging, _production},
    );
  }
}
