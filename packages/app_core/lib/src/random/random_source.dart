import 'dart:math';

/// A source of randomness. Code that needs random numbers (jitter, ids) takes
/// a [RandomSource], so tests can make it predictable.
abstract interface class RandomSource {
  /// An integer from 0 (inclusive) to [max] (exclusive). [max] must be
  /// positive: a non-positive [max] is treated as 1, so the result is 0.
  int nextInt(int max);

  /// A double from 0 (inclusive) to 1 (exclusive).
  double nextDouble();
}

/// A [RandomSource] backed by a cryptographically secure generator.
final class SecureRandomSource implements RandomSource {
  /// Creates a source over a fresh secure generator, or over [random].
  new([Random? random]) : _random = random ?? Random.secure();

  final Random _random;

  @override
  int nextInt(int max) => _random.nextInt(max < 1 ? 1 : max);

  @override
  double nextDouble() => _random.nextDouble();
}
