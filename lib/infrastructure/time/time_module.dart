import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';

/// Registers the app's sources of time, randomness and ids.
///
/// Everything that needs "now", a random number or a new id asks for the
/// interface (`Clock`, `RandomSource`, `IdGenerator`), so tests substitute
/// `FakeClock`, `FixedRandomSource` and `SequentialIdGenerator`.
@module
abstract class TimeModule {
  /// The system clock.
  @lazySingleton
  Clock clock() => const SystemClock();

  /// A cryptographically secure random source.
  @lazySingleton
  RandomSource randomSource() => SecureRandomSource();

  /// Random version 4 UUIDs.
  @lazySingleton
  IdGenerator idGenerator(RandomSource random) => RandomIdGenerator(random);
}
