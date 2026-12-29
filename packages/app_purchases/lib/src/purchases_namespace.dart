import 'package:app_core/app_core.dart';

/// The package's own local stores (names are on-disk file names: they never
/// change).
enum PurchasesNamespace implements StorageNamespace {
  /// What the user owns, so the app works offline.
  entitlements;

  @override
  String get storageName => switch (this) {
    entitlements => 'purchases_entitlements',
  };

  @override
  StorageScope get scope => switch (this) {
    entitlements => StorageScope.device,
  };

  @override
  List<StorageMigration> get migrations => switch (this) {
    entitlements => const [],
  };
}
