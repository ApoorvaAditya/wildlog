import 'package:app_core/app_core.dart';

/// Every local store the app uses. One value per feature that persists data.
///
/// Being an enum, the set is closed and duplicate-free at compile time: a
/// feature cannot open a misspelled or colliding store. Add a value when a
/// new feature needs storage; both `switch`es below then fail to compile until
/// the new value has its store name and migrations.
///
/// Store names are spelled out (not `name`) because they name files on disk:
/// renaming an enum value must never orphan users' data. They are pinned by
/// `app_storage_namespace_test.dart`.
enum AppStorageNamespace implements StorageNamespace {
  /// The statuses the user set for parks.
  parkStatuses,

  /// The user's visits.
  visits,

  /// The user's ranking of parks.
  parkRankings,

  /// What the user still wants to do at parks.
  parkPlans,

  /// App-wide settings.
  settings,

  /// Saved copies of fetched data, shown when the network is not available.
  offlineCache;

  @override
  String get storageName => switch (this) {
    parkStatuses => 'park_statuses',
    visits => 'visits',
    parkRankings => 'park_rankings',
    parkPlans => 'park_plans',
    settings => 'settings',
    offlineCache => 'offline_cache',
  };

  /// Whose data each store holds. Signing out erases the `user` stores and
  /// keeps the `device` ones (theme and language survive a sign-out).
  @override
  StorageScope get scope => switch (this) {
    parkStatuses => StorageScope.user,
    visits => StorageScope.user,
    parkRankings => StorageScope.user,
    parkPlans => StorageScope.user,
    settings => StorageScope.device,
    offlineCache => StorageScope.user,
  };

  /// Still at schema version 1 everywhere. When a feature's stored data
  /// changes shape, append a migration for it (never edit shipped ones);
  /// see `AGENTS.md`.
  @override
  List<StorageMigration> get migrations => switch (this) {
    parkStatuses => const [],
    visits => const [],
    parkRankings => const [],
    parkPlans => const [],
    settings => const [],
    offlineCache => const [],
  };
}
