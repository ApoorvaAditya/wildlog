import 'package:app_ads/src/ad_gateways.dart';
import 'package:app_ads/src/ad_types.dart';
import 'package:app_core/app_core.dart';
import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

/// Shows ads, enforcing the rules that keep an app within the ad networks'
/// and stores' policies. Never throws: an ad that cannot be shown is an
/// outcome, and the screen carries on without it.
abstract interface class AdsService {
  /// Who the ads are for.
  AdSettings get settings;

  /// Collects consent (and, for personalised ads on iOS, tracking permission)
  /// and initialises the ad SDK. Call it once, at a calm moment after the
  /// first frame, and before showing ads. Safe to call again. Returns whether
  /// ads may be requested.
  Future<bool> prepare();

  /// Whether an ad of [format] may be requested right now, and with which
  /// unit, or why not.
  AdPermission permission(AdFormat format);

  /// Shows an interstitial, if allowed.
  Future<AdOutcome> showInterstitial();

  /// Shows an app-open ad, if allowed.
  Future<AdOutcome> showAppOpen();

  /// Shows a rewarded ad the user chose to watch, if allowed.
  Future<RewardOutcome> showRewarded();

  /// Shows a rewarded interstitial, if allowed.
  Future<RewardOutcome> showRewardedInterstitial();

  /// A banner [width] wide, or nothing when banners are not allowed.
  Widget banner({required double width});

  /// A native ad, or nothing when native ads are not allowed.
  Widget native({NativeAdStyle style = NativeAdStyle.medium});

  /// Whether to offer a "Privacy settings" entry for ads.
  Future<bool> get privacyOptionsRequired;

  /// Shows the form where the user changes their ad consent.
  @useResult
  Future<Either<AdFailure, Unit>> showPrivacyOptions();
}

/// The rules in one place:
///
/// 1. **Ad-free users see no ads** ([AdEntitlement]).
/// 2. **No ad request without consent** where it is required ([AdConsent]);
///    children's settings never ask, and never personalise.
/// 3. **Personalised only when allowed:** the settings say so, consent was
///    given and, on iOS, tracking was allowed. Otherwise contextual ads.
/// 4. **Test ads outside production**, whatever ids are configured.
/// 5. **Full-screen ads are spaced** by the [AdPolicy] and never stack.
/// 6. Rewarded ads are user-initiated, so they are not spaced.
///
/// Typestate: obtained through `start`, which holds the settings it was built
/// with; [prepare] then does the platform work.
@Singleton(as: AdsService)
final class DefaultAdsService implements AdsService {
  new _(
    this.settings,
    this._units,
    this._policy,
    this._platform,
    this._environment,
    this._entitlement,
    this._consent,
    this._tracking,
    this._sdk,
    this._logger,
    this._clock,
  );

  /// Builds the service for the app's [settings] and configuration.
  @factoryMethod
  new start(
    AdSettings settings,
    AdUnits units,
    AdPolicy policy,
    AdPlatform platform,
    AdEnvironment environment,
    AdEntitlement entitlement,
    AdConsent consent,
    TrackingPermission tracking,
    AdSdk sdk,
    AppLogger logger,
    Clock clock,
  ) : this._(
        settings,
        units,
        policy,
        platform,
        environment,
        entitlement,
        consent,
        tracking,
        sdk,
        logger,
        clock,
      );

  /// `start` with an explicit clock (tests).
  @visibleForTesting
  new startWith(
    AdSettings settings,
    AdUnits units,
    AdPolicy policy,
    AdPlatform platform,
    AdEnvironment environment,
    AdEntitlement entitlement,
    AdConsent consent,
    TrackingPermission tracking,
    AdSdk sdk,
    AppLogger logger, {
    required Clock clock,
  }) : this._(
         settings,
         units,
         policy,
         platform,
         environment,
         entitlement,
         consent,
         tracking,
         sdk,
         logger,
         clock,
       );

  @override
  final AdSettings settings;

  final AdUnits _units;
  final AdPolicy _policy;
  final AdPlatform _platform;
  final AdEnvironment _environment;
  final AdEntitlement _entitlement;
  final AdConsent _consent;
  final TrackingPermission _tracking;
  final AdSdk _sdk;
  final AppLogger _logger;
  final Clock _clock;

  Option<DateTime> _lastFullScreen = const None();
  bool _showing = false;
  bool _prepared = false;

  /// Children's and under-age settings never need consent or tracking.
  bool get _consentNeeded => settings is AdSettingsGeneral;

  @override
  Future<bool> prepare() async {
    try {
      if (_consentNeeded) await _consent.gather(settings);
      final wantsPersonalised = switch (settings) {
        AdSettingsGeneral(:final personalization) =>
          personalization == AdPersonalization.personalized,
        AdSettingsUnderAge() || AdSettingsChildDirected() => false,
      };
      if (wantsPersonalised && _platform == AdPlatform.ios) {
        await _tracking.request();
      }
      if (_canRequest) {
        await _sdk.initialize(settings);
        _prepared = true;
      }
    } on Object catch (error, stackTrace) {
      _logger.error(
        'Could not prepare ads',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _prepared;
  }

  bool get _canRequest => !_consentNeeded || _consent.canRequestAds;

  /// Whether the ads this app asks for are contextual only.
  bool get _nonPersonalized => switch (settings) {
    AdSettingsGeneral(:final personalization) =>
      personalization == AdPersonalization.nonPersonalized ||
          (_platform == AdPlatform.ios && !_tracking.allowed),
    AdSettingsUnderAge() || AdSettingsChildDirected() => true,
  };

  @override
  AdPermission permission(AdFormat format) {
    if (_entitlement.adsRemoved) {
      return const AdPermission.blocked(AdSkipReason.adFree);
    }
    if (!_prepared || !_canRequest) {
      return const AdPermission.blocked(AdSkipReason.noConsent);
    }
    return _units
        .resolve(format, _platform, _environment)
        .match(
          () => const AdPermission.blocked(AdSkipReason.notConfigured),
          (unit) => AdPermission.allowed(
            unit: unit,
            nonPersonalized: _nonPersonalized,
          ),
        );
  }

  bool get _spacedOut => _lastFullScreen.match(
    () => true,
    (last) => _clock.now().difference(last) >= _policy.minGap,
  );

  /// Runs [show] for a full-screen [format], applying permission, spacing and
  /// the one-at-a-time rule. [spaced] is false for user-initiated ads. The
  /// spacing clock only starts when the ad really was [shown].
  Future<Either<AdSkipReason, T>> _fullScreen<T>(
    AdFormat format, {
    required bool spaced,
    required bool Function(T result) shown,
    required Future<T> Function(AdUnitId unit, bool nonPersonalized) show,
  }) async {
    if (_showing) return left(AdSkipReason.alreadyShowing);
    switch (permission(format)) {
      case AdBlocked(:final reason):
        return left(reason);
      case AdAllowed(:final unit, :final nonPersonalized):
        if (spaced && !_spacedOut) return left(AdSkipReason.tooSoon);
        _showing = true;
        try {
          final result = await show(unit, nonPersonalized);
          if (spaced && shown(result)) _lastFullScreen = Some(_clock.now());
          return right(result);
        } finally {
          _showing = false;
        }
    }
  }

  Future<AdOutcome> _plain(
    AdFormat format,
    Future<Either<AdFailure, Unit>> Function(
      AdUnitId, {
      required bool nonPersonalized,
    })
    show,
  ) async {
    final result = await _fullScreen(
      format,
      spaced: true,
      shown: (r) => r.isRight(),
      show: (unit, nonPersonalized) =>
          show(unit, nonPersonalized: nonPersonalized),
    );
    final outcome = result.match(
      AdOutcome.skipped,
      (shown) => shown.match(AdOutcome.failed, (_) => const AdOutcome.shown()),
    );
    return outcome;
  }

  Future<RewardOutcome> _rewarded(
    AdFormat format,
    Future<Either<AdFailure, Option<RewardGrant>>> Function(
      AdUnitId, {
      required bool nonPersonalized,
    })
    show, {
    required bool spaced,
  }) async {
    final result = await _fullScreen(
      format,
      spaced: spaced,
      shown: (r) => r.isRight(),
      show: (unit, nonPersonalized) =>
          show(unit, nonPersonalized: nonPersonalized),
    );
    final outcome = result.match(
      RewardOutcome.skipped,
      (shown) => shown.match(
        RewardOutcome.failed,
        (grant) => grant.match(
          () => const RewardOutcome.dismissed(),
          (g) => RewardOutcome.earned(amount: g.amount, type: g.type),
        ),
      ),
    );
    return outcome;
  }

  @override
  Future<AdOutcome> showInterstitial() =>
      _plain(AdFormat.interstitial, _sdk.showInterstitial);

  @override
  Future<AdOutcome> showAppOpen() => _plain(AdFormat.appOpen, _sdk.showAppOpen);

  @override
  Future<RewardOutcome> showRewarded() =>
      _rewarded(AdFormat.rewarded, _sdk.showRewarded, spaced: false);

  @override
  Future<RewardOutcome> showRewardedInterstitial() => _rewarded(
    AdFormat.rewardedInterstitial,
    _sdk.showRewardedInterstitial,
    spaced: true,
  );

  @override
  Widget banner({required double width}) =>
      switch (permission(AdFormat.banner)) {
        AdAllowed(:final unit, :final nonPersonalized) => _sdk.banner(
          unit,
          nonPersonalized: nonPersonalized,
          width: width,
        ),
        AdBlocked() => const SizedBox.shrink(),
      };

  @override
  Widget native({NativeAdStyle style = NativeAdStyle.medium}) =>
      switch (permission(AdFormat.native)) {
        AdAllowed(:final unit, :final nonPersonalized) => _sdk.native(
          unit,
          nonPersonalized: nonPersonalized,
          style: style,
        ),
        AdBlocked() => const SizedBox.shrink(),
      };

  @override
  Future<bool> get privacyOptionsRequired async =>
      _consentNeeded && await _consent.privacyOptionsRequired;

  @override
  Future<Either<AdFailure, Unit>> showPrivacyOptions() =>
      _consent.showPrivacyOptions();
}
