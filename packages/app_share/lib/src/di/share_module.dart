import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppSharePackageModule` (list it in `externalPackageModulesBefore`).
@InjectableInit.microPackage()
void initSharePackage() {}
