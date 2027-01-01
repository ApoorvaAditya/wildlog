// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_share/app_share.dart' as _i288;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:wildlog/config/app_config.dart' as _i247;
import 'package:wildlog/features/offline_data/application/clear_offline_data.dart'
    as _i193;
import 'package:wildlog/features/offline_data/presentation/bloc/offline_data_bloc.dart'
    as _i910;
import 'package:wildlog/features/parks/application/get_park_overview.dart'
    as _i840;
import 'package:wildlog/features/parks/application/set_park_status.dart'
    as _i406;
import 'package:wildlog/features/parks/data/datasources/asset_park_catalog_data_source.dart'
    as _i266;
import 'package:wildlog/features/parks/data/datasources/park_catalog_data_source.dart'
    as _i724;
import 'package:wildlog/features/parks/data/datasources/park_progress_local_data_source.dart'
    as _i483;
import 'package:wildlog/features/parks/data/datasources/park_progress_local_data_source_impl.dart'
    as _i1031;
import 'package:wildlog/features/parks/data/parks_data_module.dart' as _i700;
import 'package:wildlog/features/parks/data/repositories/park_repository_impl.dart'
    as _i14;
import 'package:wildlog/features/parks/domain/repositories/i_park_repository.dart'
    as _i629;
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart'
    as _i1062;
import 'package:wildlog/features/plans/application/change_park_plan.dart'
    as _i437;
import 'package:wildlog/features/plans/application/get_park_plans.dart' as _i37;
import 'package:wildlog/features/plans/data/datasources/park_plan_local_data_source.dart'
    as _i119;
import 'package:wildlog/features/plans/data/datasources/park_plan_local_data_source_impl.dart'
    as _i752;
import 'package:wildlog/features/plans/data/park_plans_data_module.dart'
    as _i923;
import 'package:wildlog/features/plans/data/repositories/park_plan_repository_impl.dart'
    as _i658;
import 'package:wildlog/features/plans/domain/repositories/i_park_plan_repository.dart'
    as _i865;
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart'
    as _i252;
import 'package:wildlog/features/ranking/application/change_ranking.dart'
    as _i89;
import 'package:wildlog/features/ranking/application/get_rankings.dart'
    as _i489;
import 'package:wildlog/features/ranking/data/datasources/ranking_local_data_source.dart'
    as _i151;
import 'package:wildlog/features/ranking/data/datasources/ranking_local_data_source_impl.dart'
    as _i178;
import 'package:wildlog/features/ranking/data/ranking_data_module.dart'
    as _i931;
import 'package:wildlog/features/ranking/data/repositories/ranking_repository_impl.dart'
    as _i342;
import 'package:wildlog/features/ranking/domain/repositories/i_ranking_repository.dart'
    as _i492;
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart'
    as _i212;
import 'package:wildlog/features/settings/application/get_settings.dart'
    as _i470;
import 'package:wildlog/features/settings/application/update_locale_preference.dart'
    as _i937;
import 'package:wildlog/features/settings/application/update_theme_preference.dart'
    as _i395;
import 'package:wildlog/features/settings/data/datasources/settings_local_data_source.dart'
    as _i353;
import 'package:wildlog/features/settings/data/datasources/settings_local_data_source_impl.dart'
    as _i613;
import 'package:wildlog/features/settings/data/repositories/settings_repository_impl.dart'
    as _i706;
import 'package:wildlog/features/settings/data/settings_data_module.dart'
    as _i900;
import 'package:wildlog/features/settings/domain/repositories/i_settings_repository.dart'
    as _i180;
import 'package:wildlog/features/settings/presentation/bloc/settings_bloc.dart'
    as _i779;
import 'package:wildlog/features/visits/application/visit_use_cases.dart'
    as _i1032;
import 'package:wildlog/features/visits/data/datasources/visit_local_data_source.dart'
    as _i901;
import 'package:wildlog/features/visits/data/datasources/visit_local_data_source_impl.dart'
    as _i106;
import 'package:wildlog/features/visits/data/repositories/visit_repository_impl.dart'
    as _i23;
import 'package:wildlog/features/visits/data/visits_data_module.dart' as _i967;
import 'package:wildlog/features/visits/domain/repositories/i_visit_repository.dart'
    as _i559;
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart'
    as _i336;
import 'package:wildlog/infrastructure/app/app_info_module.dart' as _i527;
import 'package:wildlog/infrastructure/app/flutter_app_lifecycle.dart' as _i811;
import 'package:wildlog/infrastructure/assets/bundle_asset_reader.dart'
    as _i487;
import 'package:wildlog/infrastructure/logging/logging_module.dart' as _i650;
import 'package:wildlog/infrastructure/network/connectivity_plus_service.dart'
    as _i242;
import 'package:wildlog/infrastructure/network/network_module.dart' as _i306;
import 'package:wildlog/infrastructure/network/no_token_refresher.dart'
    as _i916;
import 'package:wildlog/infrastructure/network/secure_storage_access_token_provider.dart'
    as _i257;
import 'package:wildlog/infrastructure/offline/offline_module.dart' as _i423;
import 'package:wildlog/infrastructure/reporting/reporting_module.dart'
    as _i220;
import 'package:wildlog/infrastructure/session/no_session_status.dart'
    as _i1071;
import 'package:wildlog/infrastructure/session/session_data_cleaner.dart'
    as _i71;
import 'package:wildlog/infrastructure/session/session_module.dart' as _i111;
import 'package:wildlog/infrastructure/storage/data_erasure_module.dart'
    as _i270;
import 'package:wildlog/infrastructure/storage/flutter_secure_storage_impl.dart'
    as _i147;
import 'package:wildlog/infrastructure/storage/hive_key_value_storage_factory.dart'
    as _i584;
import 'package:wildlog/infrastructure/time/time_module.dart' as _i879;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    await _i288.AppSharePackageModule().init(gh);
    final appInfoModule = _$AppInfoModule();
    final offlineModule = _$OfflineModule();
    final sessionModule = _$SessionModule();
    final timeModule = _$TimeModule();
    final loggingModule = _$LoggingModule();
    final settingsDataModule = _$SettingsDataModule();
    final parkPlansDataModule = _$ParkPlansDataModule();
    final visitsDataModule = _$VisitsDataModule();
    final rankingDataModule = _$RankingDataModule();
    final parksDataModule = _$ParksDataModule();
    final reportingModule = _$ReportingModule();
    final networkModule = _$NetworkModule();
    final dataErasureModule = _$DataErasureModule();
    await gh.singletonAsync<_i130.AppInfo>(
      () => appInfoModule.appInfo(),
      preResolve: true,
    );
    gh.lazySingleton<_i130.OfflinePolicy>(() => offlineModule.offlinePolicy());
    gh.lazySingleton<_i130.AuthRoutePolicy>(
      () => sessionModule.authRoutePolicy(),
    );
    gh.lazySingleton<_i130.Clock>(() => timeModule.clock());
    gh.lazySingleton<_i130.RandomSource>(() => timeModule.randomSource());
    gh.lazySingleton<_i130.IdGenerator>(
      () => timeModule.idGenerator(gh<_i130.RandomSource>()),
    );
    gh.lazySingleton<_i130.ConnectivityService>(
      () => _i242.ConnectivityPlusService.create(),
    );
    gh.lazySingleton<_i130.LogPolicy>(
      () => loggingModule.logPolicy(gh<_i247.AppConfig>()),
    );
    await gh.singletonAsync<_i130.KeyValueStorageFactory>(
      () => _i584.HiveKeyValueStorageFactory.create(),
      preResolve: true,
    );
    gh.lazySingleton<_i130.SecureStorage>(
      () => _i147.FlutterSecureStorageImpl.create(),
    );
    gh.lazySingleton<_i130.SessionStatus>(() => const _i1071.NoSessionStatus());
    gh.lazySingleton<_i130.AppLifecycle>(
      () => _i811.FlutterAppLifecycle.create(),
    );
    gh.lazySingleton<_i130.TokenRefresher>(
      () => const _i916.NoTokenRefresher(),
    );
    gh.lazySingleton<_i130.AssetReader>(() => _i487.BundleAssetReader.root());
    gh.lazySingleton<_i130.SessionExpiryListener>(
      () => const _i916.NoSessionExpiryListener(),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => settingsDataModule.settingsKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'settings',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => parkPlansDataModule.parkPlansKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'parkPlans',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => visitsDataModule.visitKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'visits',
      preResolve: true,
    );
    gh.lazySingleton<_i130.AccessTokenProvider>(
      () => _i257.SecureStorageAccessTokenProvider(gh<_i130.SecureStorage>()),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => rankingDataModule.rankingKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'parkRankings',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => offlineModule.offlineCacheStore(gh<_i130.KeyValueStorageFactory>()),
      instanceName: 'offline_cache',
      preResolve: true,
    );
    gh.lazySingleton<_i151.RankingLocalDataSource>(
      () => _i178.RankingLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'parkRankings'),
      ),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => parksDataModule.parkStatusKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'parkStatuses',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.CrashReporter>(
      () => reportingModule.crashReporter(
        gh<_i247.AppConfig>(),
        gh<_i130.AppInfo>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i724.ParkCatalogDataSource>(
      () => _i266.AssetParkCatalogDataSource(gh<_i130.AssetReader>()),
    );
    gh.lazySingleton<_i130.OfflineCache>(
      () => offlineModule.offlineCache(
        gh<_i130.KeyValueStorage>(instanceName: 'offline_cache'),
      ),
    );
    gh.lazySingleton<_i353.SettingsLocalDataSource>(
      () => _i613.SettingsLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'settings'),
      ),
    );
    gh.lazySingleton<_i483.ParkProgressLocalDataSource>(
      () => _i1031.ParkProgressLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'parkStatuses'),
      ),
    );
    gh.lazySingleton<_i119.ParkPlanLocalDataSource>(
      () => _i752.ParkPlanLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'parkPlans'),
      ),
    );
    gh.lazySingleton<_i130.AppLogger>(
      () => loggingModule.appLogger(
        gh<_i130.CrashReporter>(),
        gh<_i130.LogPolicy>(),
        gh<_i130.Clock>(),
        gh<_i130.IdGenerator>(),
      ),
    );
    gh.lazySingleton<_i901.VisitLocalDataSource>(
      () => _i106.VisitLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'visits'),
      ),
    );
    gh.lazySingleton<_i559.IVisitRepository>(
      () => _i23.VisitRepositoryImpl(
        gh<_i901.VisitLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i247.AppConfig>(),
        gh<_i130.AccessTokenProvider>(),
        gh<_i130.TokenRefresher>(),
        gh<_i130.SessionExpiryListener>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i193.ClearOfflineData>(
      () => _i193.ClearOfflineData(gh<_i130.OfflineCache>()),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.userDataEraserFor(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.AppLogger>(),
      ),
      instanceName: 'user_data_eraser',
    );
    gh.factory<_i910.OfflineDataBloc>(
      () => _i910.OfflineDataBloc(gh<_i193.ClearOfflineData>()),
    );
    gh.factory<_i1032.GetVisits>(
      () => _i1032.GetVisits(gh<_i559.IVisitRepository>()),
    );
    gh.factory<_i1032.DeleteVisit>(
      () => _i1032.DeleteVisit(gh<_i559.IVisitRepository>()),
    );
    gh.lazySingleton<_i492.IRankingRepository>(
      () => _i342.RankingRepositoryImpl(
        gh<_i151.RankingLocalDataSource>(),
        gh<_i130.Clock>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i629.IParkRepository>(
      () => _i14.ParkRepositoryImpl(
        gh<_i724.ParkCatalogDataSource>(),
        gh<_i483.ParkProgressLocalDataSource>(),
        gh<_i130.Clock>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i840.GetParkOverview>(
      () => _i840.GetParkOverview(gh<_i629.IParkRepository>()),
    );
    gh.factory<_i840.GetCountries>(
      () => _i840.GetCountries(gh<_i629.IParkRepository>()),
    );
    gh.factory<_i406.SetParkStatus>(
      () => _i406.SetParkStatus(gh<_i629.IParkRepository>()),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.localDataEraser(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.SecureStorage>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i865.IParkPlanRepository>(
      () => _i658.ParkPlanRepositoryImpl(
        gh<_i119.ParkPlanLocalDataSource>(),
        gh<_i130.Clock>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i180.ISettingsRepository>(
      () => _i706.SettingsRepositoryImpl(
        gh<_i353.SettingsLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.singleton<_i71.SessionDataCleaner>(
      () => _i71.SessionDataCleaner(
        gh<_i130.SessionStatus>(),
        gh<_i130.LocalDataEraser>(instanceName: 'user_data_eraser'),
        gh<_i130.AppLogger>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i1032.SaveVisit>(
      () => _i1032.SaveVisit(
        gh<_i559.IVisitRepository>(),
        gh<_i130.IdGenerator>(),
        gh<_i130.Clock>(),
      ),
    );
    gh.factory<_i89.ChangeRanking>(
      () => _i89.ChangeRanking(gh<_i492.IRankingRepository>()),
    );
    gh.factory<_i489.GetRankings>(
      () => _i489.GetRankings(gh<_i492.IRankingRepository>()),
    );
    gh.factory<_i212.RankingBloc>(
      () =>
          _i212.RankingBloc(gh<_i489.GetRankings>(), gh<_i89.ChangeRanking>()),
    );
    gh.factory<_i437.ChangeParkPlan>(
      () => _i437.ChangeParkPlan(gh<_i865.IParkPlanRepository>()),
    );
    gh.factory<_i37.GetParkPlans>(
      () => _i37.GetParkPlans(gh<_i865.IParkPlanRepository>()),
    );
    gh.factory<_i470.GetSettings>(
      () => _i470.GetSettings(gh<_i180.ISettingsRepository>()),
    );
    gh.factory<_i937.UpdateLocalePreference>(
      () => _i937.UpdateLocalePreference(gh<_i180.ISettingsRepository>()),
    );
    gh.factory<_i395.UpdateThemePreference>(
      () => _i395.UpdateThemePreference(gh<_i180.ISettingsRepository>()),
    );
    gh.factory<_i1062.ParksBloc>(
      () => _i1062.ParksBloc(
        gh<_i840.GetCountries>(),
        gh<_i840.GetParkOverview>(),
        gh<_i406.SetParkStatus>(),
      ),
    );
    gh.factory<_i336.VisitsBloc>(
      () => _i336.VisitsBloc(
        gh<_i1032.GetVisits>(),
        gh<_i1032.SaveVisit>(),
        gh<_i1032.DeleteVisit>(),
      ),
    );
    gh.factory<_i252.ParkPlansBloc>(
      () => _i252.ParkPlansBloc(
        gh<_i37.GetParkPlans>(),
        gh<_i437.ChangeParkPlan>(),
      ),
    );
    gh.factory<_i779.SettingsBloc>(
      () => _i779.SettingsBloc(
        gh<_i470.GetSettings>(),
        gh<_i395.UpdateThemePreference>(),
        gh<_i937.UpdateLocalePreference>(),
      ),
    );
    return this;
  }
}

class _$AppInfoModule extends _i527.AppInfoModule {}

class _$OfflineModule extends _i423.OfflineModule {}

class _$SessionModule extends _i111.SessionModule {}

class _$TimeModule extends _i879.TimeModule {}

class _$LoggingModule extends _i650.LoggingModule {}

class _$SettingsDataModule extends _i900.SettingsDataModule {}

class _$ParkPlansDataModule extends _i923.ParkPlansDataModule {}

class _$VisitsDataModule extends _i967.VisitsDataModule {}

class _$RankingDataModule extends _i931.RankingDataModule {}

class _$ParksDataModule extends _i700.ParksDataModule {}

class _$ReportingModule extends _i220.ReportingModule {}

class _$NetworkModule extends _i306.NetworkModule {}

class _$DataErasureModule extends _i270.DataErasureModule {}
