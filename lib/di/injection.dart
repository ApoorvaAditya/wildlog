import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:template/config/app_config.dart';
import 'package:template/di/injection.config.dart';

/// Global service locator. Only the composition root (bootstrap, pages that
/// create blocs) should read from it; everything else gets constructor
/// injection.
final GetIt getIt = GetIt.instance;

/// Registers [config] and every `@injectable` class, then awaits all
/// `@preResolve` initialisation (e.g. opening storage) before returning.
///
/// Only implementations matching `config.environment` (or with no
/// `@Environment` annotation) are registered, so a class can be limited to
/// e.g. production with `@Environment('production')`.
// AppConfig is registered by hand above `getIt.init()`, from the validated
// build-time values, so the generator must not expect an annotation for it.
@InjectableInit(ignoreUnregisteredTypes: [AppConfig])
Future<void> configureDependencies(AppConfig config) async {
  getIt.registerSingleton<AppConfig>(config);
  await getIt.init(environment: config.environment.name);
}
