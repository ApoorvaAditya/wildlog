/// Shared kernel: functional result types, validation failures, use-case
/// contract, environment and cross-cutting service interfaces (logging,
/// storage, network, crash reporting, app lifecycle).
///
/// Pure Dart. Implementations live in the app (`lib/infrastructure/`) or in
/// optional packages, and are wired with injectable.
library;

export 'src/app/app_info.dart';
export 'src/app/app_lifecycle.dart';
export 'src/app/app_version.dart';
export 'src/assets/asset_reader.dart';
export 'src/config/app_environment.dart';
export 'src/errors/value_failure.dart';
export 'src/id/unique_id.dart';
export 'src/json/json_decode.dart';
export 'src/logging/app_logger.dart';
export 'src/logging/log_level.dart';
export 'src/logging/log_policy.dart';
export 'src/logging/pii_scrubber.dart';
export 'src/logging/scrubbing_app_logger.dart';
export 'src/network/access_token.dart';
export 'src/network/access_token_provider.dart';
export 'src/network/connectivity_service.dart';
export 'src/network/http_status.dart';
export 'src/network/network_failure.dart';
export 'src/network/token_refresher.dart';
export 'src/offline/cached.dart';
export 'src/offline/fetch_with_fallback.dart';
export 'src/offline/offline_cache.dart';
export 'src/offline/offline_policy.dart';
export 'src/random/random_source.dart';
export 'src/reporting/crash_reporter.dart';
export 'src/session/auth_route_policy.dart';
export 'src/session/session_state.dart';
export 'src/storage/key_value_storage.dart';
export 'src/storage/key_value_storage_factory.dart';
export 'src/storage/local_data_eraser.dart';
export 'src/storage/secure_storage.dart';
export 'src/storage/storage_failure.dart';
export 'src/storage/storage_migrator.dart';
export 'src/storage/storage_namespace.dart';
export 'src/storage/storage_scope.dart';
export 'src/time/clock.dart';
export 'src/usecase/usecase.dart';
export 'src/values/calendar_date.dart';
export 'src/values/http_url.dart';
export 'src/values/non_empty_list.dart';
export 'src/values/search_text.dart';
