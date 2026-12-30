import 'package:integration_test/integration_test_driver.dart';

/// Runs `integration_test/app_test.dart` on a device with `flutter drive`, as
/// CI does on Linux: it reads the results from the app and shows a crash of
/// the app as one, where `flutter test` only miscounted the tests.
Future<void> main() => integrationDriver();
