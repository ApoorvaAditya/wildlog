import 'package:integration_test/integration_test.dart';

import 'app_flow.dart';
import 'headless_platform.dart';

/// The end-to-end flow without a window or a device: the real app runs in
/// Flutter's test VM with the OS plugins stubbed (`headless_platform.dart`).
///
/// Part of the normal suite: `fvm flutter test`. It covers everything above
/// the plugins. What only a device run covers (native Liquid Glass controls,
/// real Keychain, real platform channels) lives in `integration_test/`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  defineAppFlowTest(beforeStart: installHeadlessPlatform);
}
