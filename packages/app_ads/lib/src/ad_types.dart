import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ad_types.freezed.dart';

/// The kinds of ad.
enum AdFormat {
  /// A strip inside a screen.
  banner,

  /// A full-screen ad between two moments of use.
  interstitial,

  /// A full-screen ad the user chooses to watch for a reward.
  rewarded,

  /// A full-screen ad shown at a natural pause that gives a reward unless the
  /// user opts out.
  rewardedInterstitial,

  /// A full-screen ad shown while the app opens or returns to the foreground.
  appOpen,

  /// An ad drawn in the app's own style.
  native,
}

/// The platforms ads are configured for (AdMob ids differ per platform).
enum AdPlatform {
  /// Android.
  android,

  /// iOS.
  ios,
}

/// Whether ads are real or test ads.
///
/// Outside [production] only Google's test units are ever used, whatever ids
/// are configured: clicking your own live ads can get an AdMob account
/// suspended.
enum AdEnvironment {
  /// Development and staging: test ads.
  test,

  /// Live ads.
  production,
}

/// An AdMob ad unit id: `ca-app-pub-<16 digits>/<10 digits>`.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AdUnitId with _$AdUnitId {
  const new _();

  const factory _internal(String value) = _AdUnitId;

  static final RegExp _pattern = RegExp(r'^ca-app-pub-\d{16}/\d{10}$');

  /// Validates [input].
  static Either<ValueFailure<String>, AdUnitId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(AdUnitId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));

  /// Google's test unit for [format] on [platform] (from the Mobile Ads SDK's
  /// own samples). Always valid; shows clearly labelled test ads.
  // A static method, not a second factory: freezed would treat a second
  // factory as another union case.
  // ignore: prefer_constructors_over_static_methods
  static AdUnitId testUnit(AdFormat format, AdPlatform platform) {
    final id = switch ((format, platform)) {
      (AdFormat.banner, AdPlatform.android) => '6300978111',
      (AdFormat.banner, AdPlatform.ios) => '2934735716',
      (AdFormat.interstitial, AdPlatform.android) => '1033173712',
      (AdFormat.interstitial, AdPlatform.ios) => '4411468910',
      (AdFormat.rewarded, AdPlatform.android) => '5224354917',
      (AdFormat.rewarded, AdPlatform.ios) => '1712485313',
      (AdFormat.rewardedInterstitial, AdPlatform.android) => '5354046379',
      (AdFormat.rewardedInterstitial, AdPlatform.ios) => '6978759866',
      (AdFormat.appOpen, AdPlatform.android) => '9257395921',
      (AdFormat.appOpen, AdPlatform.ios) => '5575463023',
      (AdFormat.native, AdPlatform.android) => '2247696110',
      (AdFormat.native, AdPlatform.ios) => '3986624511',
    };
    return AdUnitId._internal('ca-app-pub-3940256099942544/$id');
  }
}

/// Your live ad units, per platform and format. A format you do not list is
/// not shown in production (and shows a test ad elsewhere).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AdUnits with _$AdUnits {
  const new _();

  const factory _internal(
    Map<AdFormat, AdUnitId> android,
    Map<AdFormat, AdUnitId> ios,
  ) = _AdUnits;

  /// Validates that every id is a unit of the right kind of AdMob account
  /// (not Google's shared test publisher) so a test unit cannot be passed off
  /// as a live one.
  static Either<ValueFailure<String>, AdUnits> create({
    Map<AdFormat, AdUnitId> android = const {},
    Map<AdFormat, AdUnitId> ios = const {},
  }) {
    for (final id in [...android.values, ...ios.values]) {
      if (id.value.startsWith('ca-app-pub-3940256099942544/')) {
        return left(ValueFailure.invalidFormat(failedValue: id.value));
      }
    }
    return right(
      AdUnits._internal(Map.unmodifiable(android), Map.unmodifiable(ios)),
    );
  }

  /// The unit to use for [format] on [platform] in [environment]: Google's
  /// test unit outside production, your live unit in production (`None` when
  /// you did not configure one).
  Option<AdUnitId> resolve(
    AdFormat format,
    AdPlatform platform,
    AdEnvironment environment,
  ) => switch (environment) {
    AdEnvironment.test => Some(AdUnitId.testUnit(format, platform)),
    AdEnvironment.production => Option.fromNullable(switch (platform) {
      AdPlatform.android => android[format],
      AdPlatform.ios => ios[format],
    }),
  };
}

/// Whether ads may be tailored to the user.
enum AdPersonalization {
  /// Tailored to interests, when the user consented (and, on iOS, allowed
  /// tracking).
  personalized,

  /// Contextual only.
  nonPersonalized,
}

/// The strictest content rating of ads to allow.
enum AdContentRating {
  /// General audiences.
  g,

  /// Parental guidance.
  pg,

  /// Teens.
  t,

  /// Mature.
  ma,
}

/// Who the ads are for. Each case carries only what is legal for it, so a
/// children's setting cannot be combined with personalisation.
@freezed
sealed class AdSettings with _$AdSettings {
  /// A general audience: choose personalisation and the strictest content
  /// rating to allow.
  const factory general({
    required AdPersonalization personalization,
    required AdContentRating maxRating,
  }) = AdSettingsGeneral;

  /// Users under the age of consent (for example under 16 in parts of the
  /// EEA): contextual ads only, at most PG.
  const factory underAgeOfConsent() = AdSettingsUnderAge;

  /// An app (or screen) directed at children (COPPA, the Play Families
  /// policy): contextual ads only, General rating only, no tracking prompt,
  /// no consent form. Also follow the store policies for children's apps.
  const factory childDirected() = AdSettingsChildDirected;
}

/// How often a full-screen ad may appear: at least [minGap] between two,
/// 15 seconds to 1 hour, so the app cannot be set to show one on every tap.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AdPolicy with _$AdPolicy {
  const new _();

  const factory _internal(Duration minGap) = _AdPolicy;

  /// One minute between interstitial, rewarded-interstitial and app-open ads.
  static const AdPolicy standard = AdPolicy._internal(Duration(minutes: 1));

  /// Validates [minGap] (15 seconds to 1 hour).
  static Either<ValueFailure<Duration>, AdPolicy> create(Duration minGap) {
    const min = Duration(seconds: 15);
    const max = Duration(hours: 1);
    if (minGap < min) {
      return left(ValueFailure.belowMinimum(failedValue: minGap, min: min));
    }
    return minGap > max
        ? left(ValueFailure.aboveMaximum(failedValue: minGap, max: max))
        : right(AdPolicy._internal(minGap));
  }
}

/// Why an ad was not shown, with nothing wrong.
enum AdSkipReason {
  /// The user owns the "remove ads" product.
  adFree,

  /// Consent for ads is required and not given.
  noConsent,

  /// No live ad unit is configured for this format.
  notConfigured,

  /// Another full-screen ad was shown less than the policy's gap ago.
  tooSoon,

  /// A full-screen ad is on screen already.
  alreadyShowing,
}

/// Whether an ad of some format may be requested right now.
@freezed
sealed class AdPermission with _$AdPermission {
  /// It may: use [unit], asking for contextual ads only when
  /// [nonPersonalized].
  const factory allowed({
    required AdUnitId unit,
    required bool nonPersonalized,
  }) = AdAllowed;

  /// It may not, for [reason].
  const factory blocked(AdSkipReason reason) = AdBlocked;
}

/// Why showing an ad went wrong.
@freezed
sealed class AdFailure with _$AdFailure {
  /// No ad could be loaded (no fill, offline).
  const factory noAd() = AdNoAd;

  /// The ad failed while showing, or the SDK is unavailable.
  const factory failed() = AdFailed;
}

/// What came of a request to show a full-screen ad.
@freezed
sealed class AdOutcome with _$AdOutcome {
  /// The ad was shown and closed.
  const factory shown() = AdShown;

  /// Nothing to show, for a good reason.
  const factory skipped(AdSkipReason reason) = AdSkipped;

  /// It did not work out.
  const factory failed(AdFailure failure) = AdFailedOutcome;
}

/// What came of a request to show a rewarded ad.
@freezed
sealed class RewardOutcome with _$RewardOutcome {
  /// The user watched enough: grant [amount] of [type] (as set up in AdMob).
  const factory earned({required int amount, required String type}) =
      RewardEarned;

  /// The user closed the ad before earning the reward.
  const factory dismissed() = RewardDismissed;

  /// Nothing to show, for a good reason.
  const factory skipped(AdSkipReason reason) = RewardSkipped;

  /// It did not work out.
  const factory failed(AdFailure failure) = RewardFailed;
}
