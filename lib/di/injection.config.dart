// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:template/config/app_config.dart' as _i116;
import 'package:template/features/counter/application/decrement_counter.dart'
    as _i436;
import 'package:template/features/counter/application/get_counter.dart'
    as _i947;
import 'package:template/features/counter/application/increment_counter.dart'
    as _i677;
import 'package:template/features/counter/data/counter_data_module.dart'
    as _i105;
import 'package:template/features/counter/data/datasources/counter_local_data_source.dart'
    as _i318;
import 'package:template/features/counter/data/datasources/counter_local_data_source_impl.dart'
    as _i628;
import 'package:template/features/counter/data/repositories/counter_repository_impl.dart'
    as _i922;
import 'package:template/features/counter/domain/repositories/i_counter_repository.dart'
    as _i446;
import 'package:template/features/counter/presentation/bloc/counter_bloc.dart'
    as _i629;
import 'package:template/features/offline_data/application/clear_offline_data.dart'
    as _i57;
import 'package:template/features/offline_data/presentation/bloc/offline_data_bloc.dart'
    as _i489;
import 'package:template/features/posts/application/get_posts.dart' as _i856;
import 'package:template/features/posts/data/datasources/posts_api.dart'
    as _i298;
import 'package:template/features/posts/data/datasources/posts_remote_data_source.dart'
    as _i196;
import 'package:template/features/posts/data/datasources/posts_remote_data_source_impl.dart'
    as _i874;
import 'package:template/features/posts/data/posts_data_module.dart' as _i39;
import 'package:template/features/posts/data/repositories/posts_repository_impl.dart'
    as _i146;
import 'package:template/features/posts/domain/repositories/i_posts_repository.dart'
    as _i745;
import 'package:template/features/posts/presentation/bloc/posts_bloc.dart'
    as _i28;
import 'package:template/features/settings/application/get_settings.dart'
    as _i702;
import 'package:template/features/settings/application/update_locale_preference.dart'
    as _i652;
import 'package:template/features/settings/application/update_theme_preference.dart'
    as _i119;
import 'package:template/features/settings/data/datasources/settings_local_data_source.dart'
    as _i109;
import 'package:template/features/settings/data/datasources/settings_local_data_source_impl.dart'
    as _i49;
import 'package:template/features/settings/data/repositories/settings_repository_impl.dart'
    as _i398;
import 'package:template/features/settings/data/settings_data_module.dart'
    as _i1040;
import 'package:template/features/settings/domain/repositories/i_settings_repository.dart'
    as _i611;
import 'package:template/features/settings/presentation/bloc/settings_bloc.dart'
    as _i1015;
import 'package:template/infrastructure/app/app_info_module.dart' as _i642;
import 'package:template/infrastructure/app/flutter_app_lifecycle.dart'
    as _i115;
import 'package:template/infrastructure/logging/logging_module.dart' as _i915;
import 'package:template/infrastructure/network/connectivity_plus_service.dart'
    as _i876;
import 'package:template/infrastructure/network/network_module.dart' as _i521;
import 'package:template/infrastructure/network/no_token_refresher.dart'
    as _i242;
import 'package:template/infrastructure/network/secure_storage_access_token_provider.dart'
    as _i349;
import 'package:template/infrastructure/offline/offline_module.dart' as _i773;
import 'package:template/infrastructure/reporting/reporting_module.dart'
    as _i356;
import 'package:template/infrastructure/session/no_session_status.dart' as _i69;
import 'package:template/infrastructure/session/session_data_cleaner.dart'
    as _i798;
import 'package:template/infrastructure/session/session_module.dart' as _i1027;
import 'package:template/infrastructure/storage/data_erasure_module.dart'
    as _i814;
import 'package:template/infrastructure/storage/flutter_secure_storage_impl.dart'
    as _i148;
import 'package:template/infrastructure/storage/hive_key_value_storage_factory.dart'
    as _i969;
import 'package:template/infrastructure/time/time_module.dart' as _i451;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appInfoModule = _$AppInfoModule();
    final offlineModule = _$OfflineModule();
    final sessionModule = _$SessionModule();
    final timeModule = _$TimeModule();
    final loggingModule = _$LoggingModule();
    final settingsDataModule = _$SettingsDataModule();
    final reportingModule = _$ReportingModule();
    final counterDataModule = _$CounterDataModule();
    final networkModule = _$NetworkModule();
    final dataErasureModule = _$DataErasureModule();
    final postsDataModule = _$PostsDataModule();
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
    gh.lazySingleton<_i130.LogPolicy>(
      () => loggingModule.logPolicy(gh<_i116.AppConfig>()),
    );
    gh.lazySingleton<_i130.SessionStatus>(() => const _i69.NoSessionStatus());
    gh.lazySingleton<_i130.IdGenerator>(
      () => timeModule.idGenerator(gh<_i130.RandomSource>()),
    );
    await gh.singletonAsync<_i130.KeyValueStorageFactory>(
      () => _i969.HiveKeyValueStorageFactory.create(),
      preResolve: true,
    );
    gh.lazySingleton<_i130.AppLifecycle>(
      () => _i115.FlutterAppLifecycle.create(),
    );
    gh.lazySingleton<_i130.ConnectivityService>(
      () => _i876.ConnectivityPlusService.create(),
    );
    gh.lazySingleton<_i130.SessionExpiryListener>(
      () => const _i242.NoSessionExpiryListener(),
    );
    gh.lazySingleton<_i130.SecureStorage>(
      () => _i148.FlutterSecureStorageImpl.create(),
    );
    gh.lazySingleton<_i130.TokenRefresher>(
      () => const _i242.NoTokenRefresher(),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => settingsDataModule.settingsKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'settings',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => offlineModule.offlineCacheStore(gh<_i130.KeyValueStorageFactory>()),
      instanceName: 'offline_cache',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.CrashReporter>(
      () => reportingModule.crashReporter(
        gh<_i116.AppConfig>(),
        gh<_i130.AppInfo>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i130.AccessTokenProvider>(
      () => _i349.SecureStorageAccessTokenProvider(gh<_i130.SecureStorage>()),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => counterDataModule.counterKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'counter',
      preResolve: true,
    );
    gh.lazySingleton<_i109.SettingsLocalDataSource>(
      () => _i49.SettingsLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'settings'),
      ),
    );
    gh.lazySingleton<_i130.OfflineCache>(
      () => offlineModule.offlineCache(
        gh<_i130.KeyValueStorage>(instanceName: 'offline_cache'),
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
    gh.lazySingleton<_i318.CounterLocalDataSource>(
      () => _i628.CounterLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'counter'),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i116.AppConfig>(),
        gh<_i130.AccessTokenProvider>(),
        gh<_i130.TokenRefresher>(),
        gh<_i130.SessionExpiryListener>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i57.ClearOfflineData>(
      () => _i57.ClearOfflineData(gh<_i130.OfflineCache>()),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.userDataEraserFor(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.AppLogger>(),
      ),
      instanceName: 'user_data_eraser',
    );
    gh.factory<_i489.OfflineDataBloc>(
      () => _i489.OfflineDataBloc(gh<_i57.ClearOfflineData>()),
    );
    gh.lazySingleton<_i611.ISettingsRepository>(
      () => _i398.SettingsRepositoryImpl(
        gh<_i109.SettingsLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.localDataEraser(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.SecureStorage>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i298.PostsApi>(
      () => postsDataModule.postsApi(gh<_i361.Dio>()),
    );
    gh.singleton<_i798.SessionDataCleaner>(
      () => _i798.SessionDataCleaner(
        gh<_i130.SessionStatus>(),
        gh<_i130.LocalDataEraser>(instanceName: 'user_data_eraser'),
        gh<_i130.AppLogger>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i446.ICounterRepository>(
      () => _i922.CounterRepositoryImpl(
        gh<_i318.CounterLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i436.DecrementCounter>(
      () => _i436.DecrementCounter(gh<_i446.ICounterRepository>()),
    );
    gh.factory<_i947.GetCounter>(
      () => _i947.GetCounter(gh<_i446.ICounterRepository>()),
    );
    gh.factory<_i677.IncrementCounter>(
      () => _i677.IncrementCounter(gh<_i446.ICounterRepository>()),
    );
    gh.lazySingleton<_i196.PostsRemoteDataSource>(
      () => _i874.PostsRemoteDataSourceImpl(gh<_i298.PostsApi>()),
    );
    gh.factory<_i702.GetSettings>(
      () => _i702.GetSettings(gh<_i611.ISettingsRepository>()),
    );
    gh.factory<_i652.UpdateLocalePreference>(
      () => _i652.UpdateLocalePreference(gh<_i611.ISettingsRepository>()),
    );
    gh.factory<_i119.UpdateThemePreference>(
      () => _i119.UpdateThemePreference(gh<_i611.ISettingsRepository>()),
    );
    gh.lazySingleton<_i745.IPostsRepository>(
      () => _i146.PostsRepositoryImpl(
        gh<_i196.PostsRemoteDataSource>(),
        gh<_i130.OfflineCache>(),
        gh<_i130.OfflinePolicy>(),
        gh<_i130.AppLogger>(),
        gh<_i130.Clock>(),
      ),
    );
    gh.factory<_i1015.SettingsBloc>(
      () => _i1015.SettingsBloc(
        gh<_i702.GetSettings>(),
        gh<_i119.UpdateThemePreference>(),
        gh<_i652.UpdateLocalePreference>(),
      ),
    );
    gh.factory<_i856.GetPosts>(
      () => _i856.GetPosts(gh<_i745.IPostsRepository>()),
    );
    gh.factory<_i629.CounterBloc>(
      () => _i629.CounterBloc(
        gh<_i947.GetCounter>(),
        gh<_i677.IncrementCounter>(),
        gh<_i436.DecrementCounter>(),
      ),
    );
    gh.factory<_i28.PostsBloc>(() => _i28.PostsBloc(gh<_i856.GetPosts>()));
    return this;
  }
}

class _$AppInfoModule extends _i642.AppInfoModule {}

class _$OfflineModule extends _i773.OfflineModule {}

class _$SessionModule extends _i1027.SessionModule {}

class _$TimeModule extends _i451.TimeModule {}

class _$LoggingModule extends _i915.LoggingModule {}

class _$SettingsDataModule extends _i1040.SettingsDataModule {}

class _$ReportingModule extends _i356.ReportingModule {}

class _$CounterDataModule extends _i105.CounterDataModule {}

class _$NetworkModule extends _i521.NetworkModule {}

class _$DataErasureModule extends _i814.DataErasureModule {}

class _$PostsDataModule extends _i39.PostsDataModule {}
