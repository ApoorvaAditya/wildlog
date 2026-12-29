import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'consent.freezed.dart';

/// What the user can consent to. A closed set, so a purpose cannot be
/// misspelled or invented at a call site.
enum ConsentPurpose {
  /// Product analytics.
  analytics,

  /// Crash and error reports.
  crashReporting,

  /// Personalised content.
  personalization,

  /// Marketing messages.
  marketing,
}

/// Where one purpose stands. Only [ConsentStatus.granted] allows anything:
/// not having been asked, having refused, and having decided under an older
/// policy all mean "no".
@freezed
sealed class ConsentStatus with _$ConsentStatus {
  /// The user was never asked.
  const factory notAsked() = ConsentNotAsked;

  /// The user agreed, at [at], under the current policy version.
  const factory granted(DateTime at) = ConsentGranted;

  /// The user refused (or withdrew), at [at], under the current policy
  /// version.
  const factory denied(DateTime at) = ConsentDenied;

  /// The user decided under an older policy version: ask again.
  const factory outdated() = ConsentOutdated;
}

/// Which purposes the app asks about and the version of the privacy text
/// they were asked under. Raising [version] makes every earlier decision
/// [ConsentStatus.outdated], so users are asked again when the text changes.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ConsentPolicy with _$ConsentPolicy {
  const new _();

  const factory _internal(NonEmptyList<ConsentPurpose> purposes, int version) =
      _ConsentPolicy;

  /// Validates [purposes] (at least one, no duplicates) and [version]
  /// (1 or more).
  static Either<ValueFailure<int>, ConsentPolicy> create({
    required List<ConsentPurpose> purposes,
    int version = 1,
  }) {
    if (version < 1) {
      return left(ValueFailure.belowMinimum(failedValue: version, min: 1));
    }
    final distinct = purposes.toSet().toList();
    return NonEmptyList.fromList(distinct).match(
      () => left(const ValueFailure.belowMinimum(failedValue: 0, min: 1)),
      (list) => right(ConsentPolicy._internal(list, version)),
    );
  }

  /// Whether [purpose] is asked about.
  bool asksAbout(ConsentPurpose purpose) => purposes.items.contains(purpose);
}

/// A decision as it was stored: agreed or not, when, and under which policy
/// version.
typedef StoredDecision = ({bool granted, DateTime at, int version});

/// The user's decisions, one status per purpose in the policy. Built only
/// from stored decisions and the policy, so a status cannot be invented.
///
/// `copyWith` is disabled: it would let callers rewrite a decision.
@Freezed(copyWith: false)
abstract class ConsentSnapshot with _$ConsentSnapshot {
  const new _();

  const factory _internal(Map<ConsentPurpose, ConsentStatus> statuses) =
      _ConsentSnapshot;

  /// Works out each policy purpose's status from the [stored] decisions:
  /// missing is `notAsked`, an older version is `outdated`.
  // A static method, not a second factory: freezed would treat a second
  // factory as another union case.
  // ignore: prefer_constructors_over_static_methods
  static ConsentSnapshot fromStored(
    ConsentPolicy policy,
    Map<ConsentPurpose, StoredDecision> stored,
  ) => ConsentSnapshot._internal({
    for (final purpose in policy.purposes.items)
      purpose: switch (stored[purpose]) {
        null => const ConsentStatus.notAsked(),
        final d when d.version < policy.version =>
          const ConsentStatus.outdated(),
        final d when d.granted => ConsentStatus.granted(d.at),
        final d => ConsentStatus.denied(d.at),
      },
  });

  /// The status of [purpose]; a purpose the policy does not ask about is
  /// `notAsked`.
  ConsentStatus statusOf(ConsentPurpose purpose) =>
      statuses[purpose] ?? const ConsentStatus.notAsked();

  /// Whether the user has agreed to [purpose]. False for everything else.
  bool allows(ConsentPurpose purpose) => statusOf(purpose) is ConsentGranted;

  /// Whether the app should show its consent prompt: some purpose was never
  /// asked or was decided under an older policy.
  bool get needsPrompt => statuses.values.any(
    (status) => status is ConsentNotAsked || status is ConsentOutdated,
  );
}
