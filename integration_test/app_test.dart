import 'package:integration_test/integration_test.dart';

import '../test/e2e/app_flow.dart';
import 'keystore_check.dart';

/// End-to-end flow on a real device/desktop with real plugins.
///
/// Run: `fvm flutter test integration_test -d macos` (or linux, windows,
/// an emulator, a simulator). For a run without a window, see
/// `test/e2e/app_flow_headless_test.dart`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  // The keystore check goes first: on Linux the test tool drops the result
  // of a last test that draws nothing, and then fails the run.
  defineKeystoreTest();
  defineAppFlowTest();
}
