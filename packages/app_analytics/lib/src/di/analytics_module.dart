import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppAnalyticsPackageModule`, which the app lists in
/// `externalPackageModulesBefore` to opt in (see the README).
@InjectableInit.microPackage()
void initAnalyticsPackage() {}
