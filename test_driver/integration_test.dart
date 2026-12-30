import 'package:integration_test/integration_test_driver.dart';

/// Runs `integration_test/app_test.dart` on a device with `flutter drive`,
/// which CI uses on Linux: there `flutter test` sometimes loses the count of
/// passed tests and fails a run in which every test passed.
Future<void> main() => integrationDriver();
