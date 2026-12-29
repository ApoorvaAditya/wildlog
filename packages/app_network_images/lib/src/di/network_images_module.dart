import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppNetworkImagesPackageModule`. It registers nothing today (the widget
/// needs no services); the module keeps the opt-in shape uniform across
/// packages (see the README).
@InjectableInit.microPackage()
void initNetworkImagesPackage() {}
