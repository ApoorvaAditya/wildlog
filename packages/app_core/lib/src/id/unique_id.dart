import 'package:app_core/src/errors/value_failure.dart';
import 'package:app_core/src/random/random_source.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'unique_id.freezed.dart';

/// A random version 4 UUID in its lowercase, hyphenated form.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class UniqueId with _$UniqueId {
  const new _();

  const factory _internal(String value) = _UniqueId;

  static final RegExp _pattern = RegExp(
    r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
  );

  /// Validates [input] as a version 4 UUID.
  static Either<ValueFailure<String>, UniqueId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(UniqueId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));

  /// A new id built from 16 random bytes taken from [random].
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it skips validation; this one cannot produce an invalid id)
  static UniqueId generate(RandomSource random) {
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return UniqueId._internal(_format(bytes));
  }

  /// The id whose 16 bytes are [bytes] (padded or cut to 16), with the
  /// version and variant bits set so it is always valid. For deterministic
  /// ids in tests.
  // ignore: prefer_constructors_over_static_methods (same reason as `generate`)
  static UniqueId fromBytes(List<int> bytes) {
    final padded = [
      ...bytes.take(16),
      ...List<int>.filled(16 - bytes.take(16).length, 0),
    ];
    return UniqueId._internal(_format(padded));
  }

  static String _format(List<int> bytes) {
    final b = [...bytes];
    b[6] = (b[6] & 0x0f) | 0x40; // version 4
    b[8] = (b[8] & 0x3f) | 0x80; // RFC 4122 variant
    final hex = [
      for (final byte in b) (byte & 0xff).toRadixString(16).padLeft(2, '0'),
    ].join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-'
        '${hex.substring(20)}';
  }
}

/// Creates ids. Code that needs a new id takes an [IdGenerator], so tests get
/// predictable ones.
abstract interface class IdGenerator {
  /// A new id.
  UniqueId next();
}

/// The real [IdGenerator]: random version 4 UUIDs.
final class RandomIdGenerator implements IdGenerator {
  /// Creates ids from [_random].
  const new(this._random);

  final RandomSource _random;

  @override
  UniqueId next() => UniqueId.generate(_random);
}
