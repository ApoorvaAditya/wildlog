import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:template/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the eraser that runs on sign-out.
const String userDataEraser = 'user_data_eraser';

/// Registers the erasers behind account deletion, "delete my data" and
/// sign-out.
///
/// The app-wide eraser clears every [AppStorageNamespace] store and the secure
/// storage. The `userDataEraser` clears only the stores of
/// `StorageScope.user` (so the theme and language survive a sign-out) and
/// leaves secure storage to the auth feature. When
/// the app opts in to a package that keeps its own store (for example
/// `StorePromptsNamespace`, `BiometricsNamespace`), add that package's
/// namespaces to the list so its data is erased too.
@module
abstract class DataErasureModule {
  /// The app-wide eraser.
  @lazySingleton
  LocalDataEraser localDataEraser(
    KeyValueStorageFactory factory,
    SecureStorage secure,
    AppLogger logger,
  ) => StorageDataEraser(
    factory: factory,
    secure: Some(secure),
    namespaces: AppStorageNamespace.values,
    logger: logger,
  );

  /// Erases what belongs to the user who signed out.
  @Named(userDataEraser)
  @lazySingleton
  LocalDataEraser userDataEraserFor(
    KeyValueStorageFactory factory,
    AppLogger logger,
  ) => StorageDataEraser(
    factory: factory,
    secure: const None(),
    namespaces: [
      for (final namespace in AppStorageNamespace.values)
        if (namespace.scope == StorageScope.user) namespace,
    ],
    logger: logger,
  );
}
