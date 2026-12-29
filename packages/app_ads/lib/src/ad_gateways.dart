import 'package:app_ads/src/ad_types.dart';
import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Whether the user paid to remove ads. Implemented by the app, typically
/// from `app_purchases` entitlements (`owns(removeAds)`); read each time ads
/// are about to be shown, so buying takes effect at once.
abstract interface class AdEntitlement {
  /// True when no ad may be shown.
  bool get adsRemoved;
}

/// What the user agreed to, for ads. Implemented over Google's User Messaging
/// Platform (`UmpAdConsent`) or by the app (for example from `app_privacy`).
/// Never throws.
abstract interface class AdConsent {
  /// Runs the consent flow if one is required (the system form shows for users
  /// in regions that need it) and returns whether ads may be requested.
  Future<bool> gather(AdSettings settings);

  /// Whether ads may be requested, as of the last [gather]. False until then.
  bool get canRequestAds;

  /// Whether the user must be offered a way to change their choice (a
  /// "Privacy settings" entry).
  Future<bool> get privacyOptionsRequired;

  /// Shows the form where the user changes their choice.
  @useResult
  Future<Either<AdFailure, Unit>> showPrivacyOptions();
}

/// iOS App Tracking Transparency: the system prompt that allows personalised
/// ads. A no-op that reports "allowed" where there is nothing to ask (Android).
/// Never throws.
abstract interface class TrackingPermission {
  /// Asks (the system dialog shows once) and returns whether tracking is
  /// allowed.
  Future<bool> request();

  /// Whether tracking is allowed, as of the last [request].
  bool get allowed;
}

/// A reward the ad network grants: an amount of a named item (set up in the
/// AdMob console).
typedef RewardGrant = ({int amount, String type});

/// How big a native ad is drawn.
enum NativeAdStyle {
  /// A compact row.
  small,

  /// A card.
  medium,
}

/// The ad network SDK, in the package's types. The production implementation
/// is `GoogleMobileAdsSdk`; the service's rules are tested against a fake.
/// Never throws.
abstract interface class AdSdk {
  /// Initialises the SDK with the request rules of [settings].
  Future<void> initialize(AdSettings settings);

  /// Loads and shows an interstitial; completes when it is closed.
  Future<Either<AdFailure, Unit>> showInterstitial(
    AdUnitId unit, {
    required bool nonPersonalized,
  });

  /// Loads and shows a rewarded ad; completes when it is closed. `None` when
  /// the user closed it before earning the reward.
  Future<Either<AdFailure, Option<RewardGrant>>> showRewarded(
    AdUnitId unit, {
    required bool nonPersonalized,
  });

  /// Loads and shows a rewarded interstitial; completes when it is closed.
  Future<Either<AdFailure, Option<RewardGrant>>> showRewardedInterstitial(
    AdUnitId unit, {
    required bool nonPersonalized,
  });

  /// Loads and shows an app-open ad; completes when it is closed.
  Future<Either<AdFailure, Unit>> showAppOpen(
    AdUnitId unit, {
    required bool nonPersonalized,
  });

  /// A banner [width] logical pixels wide that loads itself.
  Widget banner(
    AdUnitId unit, {
    required bool nonPersonalized,
    required double width,
  });

  /// A native ad in the given [style] that loads itself.
  Widget native(
    AdUnitId unit, {
    required bool nonPersonalized,
    required NativeAdStyle style,
  });
}
