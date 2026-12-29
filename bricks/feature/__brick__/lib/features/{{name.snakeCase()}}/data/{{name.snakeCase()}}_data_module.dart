import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:{{package}}/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the {{name.sentenceCase()}} feature's [KeyValueStorage].
const String {{name.camelCase()}}Storage = '{{name.camelCase()}}';

/// Registers the feature's own storage, opened before the app starts.
@module
abstract class {{name.pascalCase()}}DataModule {
  /// The feature's isolated store. Fails to compile until
  /// `AppStorageNamespace.{{name.camelCase()}}` exists (see the brick README).
  @preResolve
  @singleton
  @Named({{name.camelCase()}}Storage)
  Future<KeyValueStorage> {{name.camelCase()}}KeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.{{name.camelCase()}});
}
