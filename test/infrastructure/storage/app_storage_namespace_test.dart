import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wildlog/infrastructure/storage/app_storage_namespace.dart';

void main() {
  test('store names are pinned: they name files on disk', () {
    // Renaming one of these orphans every user's data. Change a name only
    // together with a data migration plan.
    expect(
      {for (final n in AppStorageNamespace.values) n: n.storageName},
      {
        AppStorageNamespace.parkStatuses: 'park_statuses',
        AppStorageNamespace.visits: 'visits',
        AppStorageNamespace.parkRankings: 'park_rankings',
        AppStorageNamespace.parkPlans: 'park_plans',
        AppStorageNamespace.settings: 'settings',
        AppStorageNamespace.offlineCache: 'offline_cache',
      },
    );
  });

  test('names are distinct snake_case identifiers', () {
    final names = AppStorageNamespace.values.map((n) => n.storageName);
    expect(names.toSet(), hasLength(AppStorageNamespace.values.length));
    expect(names, everyElement(matches(RegExp(r'^[a-z][a-z0-9_]*$'))));
  });

  test('every namespace is at a known schema version', () {
    for (final namespace in AppStorageNamespace.values) {
      expect(namespace.schemaVersion, namespace.migrations.length + 1);
    }
  });

  test('scopes are pinned: sign-out erases user data, not device settings', () {
    expect(
      {for (final n in AppStorageNamespace.values) n: n.scope},
      {
        AppStorageNamespace.parkStatuses: StorageScope.user,
        AppStorageNamespace.visits: StorageScope.user,
        AppStorageNamespace.parkRankings: StorageScope.user,
        AppStorageNamespace.parkPlans: StorageScope.user,
        AppStorageNamespace.settings: StorageScope.device,
        AppStorageNamespace.offlineCache: StorageScope.user,
      },
    );
  });
}
