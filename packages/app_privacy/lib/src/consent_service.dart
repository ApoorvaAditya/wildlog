import 'dart:async';
import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_privacy/src/consent.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'consent_service.freezed.dart';

/// DI name of the consent store.
const String consentStorage = 'privacy_consent';

/// Why a consent decision was not recorded.
@freezed
sealed class ConsentFailure with _$ConsentFailure {
  /// A purpose the policy does not ask about.
  const factory notInPolicy(ConsentPurpose purpose) = ConsentNotInPolicy;

  /// The decision could not be saved.
  const factory storage() = ConsentStorageFailure;
}

/// The user's consent. It defaults to *no*: nothing is allowed until the user
/// says so. Never throws.
abstract interface class ConsentService {
  /// The current decisions.
  ConsentSnapshot get snapshot;

  /// Every change of [snapshot].
  Stream<ConsentSnapshot> get changes;

  /// Records the user's [decisions] (`true` = agreed) for the purposes
  /// given, leaving the others as they are.
  @useResult
  Future<Either<ConsentFailure, Unit>> record(
    Map<ConsentPurpose, bool> decisions,
  );

  /// Withdraws consent for every purpose in the policy (recorded as a
  /// refusal, so the user is not asked again until the policy changes).
  @useResult
  Future<Either<ConsentFailure, Unit>> withdrawAll();
}

/// [ConsentService] that keeps decisions in its own [KeyValueStorage].
///
/// Typestate: obtained only through [start], so the stored decisions are
/// already loaded. Unreadable stored decisions count as "not asked": no
/// consent is ever assumed.
@Singleton(as: ConsentService)
final class StoredConsentService implements ConsentService {
  new _(this._storage, this._policy, this._logger, this._clock, this._stored)
    : _snapshot = ConsentSnapshot.fromStored(_policy, _stored);

  /// Loads the stored decisions.
  @factoryMethod
  @preResolve
  static Future<StoredConsentService> start(
    @Named(consentStorage) KeyValueStorage storage,
    ConsentPolicy policy,
    AppLogger logger,
    Clock clock,
  ) => startWith(storage, policy, logger, clock: clock);

  /// [start] with an explicit clock (tests).
  @visibleForTesting
  static Future<StoredConsentService> startWith(
    KeyValueStorage storage,
    ConsentPolicy policy,
    AppLogger logger, {
    required Clock clock,
  }) async {
    final read = await storage.read(_key);
    if (read.isLeft()) logger.error('Could not read the consent decisions');
    final stored = read
        .getOrElse((_) => const None())
        .match(() => <ConsentPurpose, StoredDecision>{}, _decode);
    return StoredConsentService._(storage, policy, logger, clock, stored);
  }

  static const String _key = 'decisions';

  /// The stored spelling of each purpose. Spelled out, not `Enum.name`: it
  /// is on-disk data and must survive renames and obfuscation.
  static String _wire(ConsentPurpose purpose) => switch (purpose) {
    ConsentPurpose.analytics => 'analytics',
    ConsentPurpose.crashReporting => 'crash_reporting',
    ConsentPurpose.personalization => 'personalization',
    ConsentPurpose.marketing => 'marketing',
  };

  final KeyValueStorage _storage;
  final ConsentPolicy _policy;
  final AppLogger _logger;
  final Clock _clock;
  final StreamController<ConsentSnapshot> _controller =
      StreamController<ConsentSnapshot>.broadcast();

  Map<ConsentPurpose, StoredDecision> _stored;
  ConsentSnapshot _snapshot;

  @override
  ConsentSnapshot get snapshot => _snapshot;

  @override
  Stream<ConsentSnapshot> get changes => _controller.stream;

  /// Malformed entries are ignored one by one (that purpose is asked again).
  static Map<ConsentPurpose, StoredDecision> _decode(String raw) =>
      decodeJsonObject(raw).match(() => {}, (json) {
        final out = <ConsentPurpose, StoredDecision>{};
        for (final purpose in ConsentPurpose.values) {
          final entry = json[_wire(purpose)];
          if (entry is! Map<String, dynamic>) continue;
          final granted = entry['granted'];
          final at = DateTime.tryParse('${entry['at']}');
          final version = entry['version'];
          if (granted is bool && at != null && version is int && version >= 1) {
            out[purpose] = (granted: granted, at: at, version: version);
          }
        }
        return out;
      });

  String _encode(Map<ConsentPurpose, StoredDecision> stored) => jsonEncode({
    for (final entry in stored.entries)
      _wire(entry.key): {
        'granted': entry.value.granted,
        'at': entry.value.at.toIso8601String(),
        'version': entry.value.version,
      },
  });

  @override
  Future<Either<ConsentFailure, Unit>> record(
    Map<ConsentPurpose, bool> decisions,
  ) async {
    for (final purpose in decisions.keys) {
      if (!_policy.asksAbout(purpose)) {
        return left(ConsentFailure.notInPolicy(purpose));
      }
    }
    final at = _clock.now();
    final next = {
      ..._stored,
      for (final entry in decisions.entries)
        entry.key: (granted: entry.value, at: at, version: _policy.version),
    };
    if ((await _storage.write(_key, _encode(next))).isLeft()) {
      _logger.error('Could not save the consent decisions');
      return left(const ConsentFailure.storage());
    }
    _stored = next;
    _snapshot = ConsentSnapshot.fromStored(_policy, next);
    _controller.add(_snapshot);
    return right(unit);
  }

  @override
  Future<Either<ConsentFailure, Unit>> withdrawAll() =>
      record({for (final purpose in _policy.purposes.items) purpose: false});
}
