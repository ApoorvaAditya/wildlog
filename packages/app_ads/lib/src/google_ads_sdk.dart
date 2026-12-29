import 'dart:async';

import 'package:app_ads/src/ad_gateways.dart';
import 'package:app_ads/src/ad_types.dart';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:injectable/injectable.dart';

/// What a full-screen ad without a reward completes with. (A named constant
/// because the SDK methods' `unit` parameter would shadow fpdart's `unit`.)
const Unit _done = unit;

/// [AdSdk] over `google_mobile_ads` (AdMob).
///
/// The calls into the SDK need the platform and an AdMob account, so they are
/// exercised by running the app with test ads; the rules that decide what to
/// ask the SDK for are in `DefaultAdsService` (tested), and the mappings below
/// ([requestConfigurationOf], [adRequestOf]) are tested too.
@LazySingleton(as: AdSdk)
final class GoogleMobileAdsSdk implements AdSdk {
  /// Creates the SDK adapter.
  const new();

  /// The SDK's request rules for [settings]: age treatment and the strictest
  /// content rating.
  static RequestConfiguration requestConfigurationOf(AdSettings settings) =>
      switch (settings) {
        AdSettingsGeneral(:final maxRating) => RequestConfiguration(
          maxAdContentRating: _rating(maxRating),
          ageRestrictedTreatment: AgeRestrictedTreatment.unspecified,
        ),
        AdSettingsUnderAge() => RequestConfiguration(
          maxAdContentRating: MaxAdContentRating.pg,
          ageRestrictedTreatment: AgeRestrictedTreatment.teen,
        ),
        AdSettingsChildDirected() => RequestConfiguration(
          maxAdContentRating: MaxAdContentRating.g,
          ageRestrictedTreatment: AgeRestrictedTreatment.child,
        ),
      };

  static String _rating(AdContentRating rating) => switch (rating) {
    AdContentRating.g => MaxAdContentRating.g,
    AdContentRating.pg => MaxAdContentRating.pg,
    AdContentRating.t => MaxAdContentRating.t,
    AdContentRating.ma => MaxAdContentRating.ma,
  };

  /// The request for an ad, contextual only when [nonPersonalized].
  static AdRequest adRequestOf({required bool nonPersonalized}) =>
      AdRequest(nonPersonalizedAds: nonPersonalized);

  // coverage:ignore-start
  // Calls into the Google Mobile Ads SDK: they need the platform and an
  // AdMob account, and are exercised by running the app with test ads.

  @override
  Future<void> initialize(AdSettings settings) async {
    await MobileAds.instance.updateRequestConfiguration(
      requestConfigurationOf(settings),
    );
    await MobileAds.instance.initialize();
  }

  /// Loads with [load] and shows with [show]; completes when the ad closes.
  Future<Either<AdFailure, T>> _fullScreen<A extends Ad, T>({
    required void Function(
      void Function(A) onLoaded,
      void Function(LoadAdError) onFailed,
    )
    load,
    required Future<void> Function(A ad, Completer<Either<AdFailure, T>> done)
    show,
  }) async {
    final done = Completer<Either<AdFailure, T>>();
    try {
      load(
        (ad) => unawaited(
          show(ad, done).catchError((Object _) {
            if (!done.isCompleted) {
              done.complete(left(const AdFailure.failed()));
            }
          }),
        ),
        (_) {
          if (!done.isCompleted) done.complete(left(const AdFailure.noAd()));
        },
      );
      return await done.future;
    } on Object {
      return left(const AdFailure.failed());
    }
  }

  FullScreenContentCallback<T> _closing<T extends Ad, R>(
    Completer<Either<AdFailure, R>> done,
    R Function() result,
  ) => FullScreenContentCallback<T>(
    onAdDismissedFullScreenContent: (ad) {
      unawaited(ad.dispose());
      if (!done.isCompleted) done.complete(right(result()));
    },
    onAdFailedToShowFullScreenContent: (ad, _) {
      unawaited(ad.dispose());
      if (!done.isCompleted) done.complete(left(const AdFailure.failed()));
    },
  );

  @override
  Future<Either<AdFailure, Unit>> showInterstitial(
    AdUnitId unit, {
    required bool nonPersonalized,
  }) => _fullScreen<InterstitialAd, Unit>(
    load: (onLoaded, onFailed) => unawaited(
      InterstitialAd.load(
        adUnitId: unit.value,
        request: adRequestOf(nonPersonalized: nonPersonalized),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: onLoaded,
          onAdFailedToLoad: onFailed,
        ),
      ),
    ),
    show: (ad, done) async {
      ad.fullScreenContentCallback = _closing<InterstitialAd, Unit>(
        done,
        () => _done,
      );
      await ad.show();
    },
  );

  @override
  Future<Either<AdFailure, Unit>> showAppOpen(
    AdUnitId unit, {
    required bool nonPersonalized,
  }) => _fullScreen<AppOpenAd, Unit>(
    load: (onLoaded, onFailed) => unawaited(
      AppOpenAd.load(
        adUnitId: unit.value,
        request: adRequestOf(nonPersonalized: nonPersonalized),
        adLoadCallback: AppOpenAdLoadCallback(
          onAdLoaded: onLoaded,
          onAdFailedToLoad: onFailed,
        ),
      ),
    ),
    show: (ad, done) async {
      ad.fullScreenContentCallback = _closing<AppOpenAd, Unit>(
        done,
        () => _done,
      );
      await ad.show();
    },
  );

  @override
  Future<Either<AdFailure, Option<RewardGrant>>> showRewarded(
    AdUnitId unit, {
    required bool nonPersonalized,
  }) => _rewarded(
    load: (onLoaded, onFailed) => unawaited(
      RewardedAd.load(
        adUnitId: unit.value,
        request: adRequestOf(nonPersonalized: nonPersonalized),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: onLoaded,
          onAdFailedToLoad: onFailed,
        ),
      ),
    ),
  );

  @override
  Future<Either<AdFailure, Option<RewardGrant>>> showRewardedInterstitial(
    AdUnitId unit, {
    required bool nonPersonalized,
  }) => _rewarded(
    load: (onLoaded, onFailed) => unawaited(
      RewardedInterstitialAd.load(
        adUnitId: unit.value,
        request: adRequestOf(nonPersonalized: nonPersonalized),
        rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
          onAdLoaded: onLoaded,
          onAdFailedToLoad: onFailed,
        ),
      ),
    ),
  );

  Future<Either<AdFailure, Option<RewardGrant>>> _rewarded({
    required void Function(
      void Function(Ad) onLoaded,
      void Function(LoadAdError) onFailed,
    )
    load,
  }) {
    Option<RewardGrant> grant = const None();
    return _fullScreen<Ad, Option<RewardGrant>>(
      load: load,
      show: (ad, done) async {
        void onReward(AdWithoutView _, RewardItem item) {
          grant = Some((amount: item.amount.toInt(), type: item.type));
        }

        if (ad is RewardedAd) {
          ad.fullScreenContentCallback =
              _closing<RewardedAd, Option<RewardGrant>>(done, () => grant);
          await ad.show(onUserEarnedReward: onReward);
        } else if (ad is RewardedInterstitialAd) {
          ad.fullScreenContentCallback =
              _closing<RewardedInterstitialAd, Option<RewardGrant>>(
                done,
                () => grant,
              );
          await ad.show(onUserEarnedReward: onReward);
        }
      },
    );
  }

  @override
  Widget banner(
    AdUnitId unit, {
    required bool nonPersonalized,
    required double width,
  }) => _BannerView(
    unit: unit,
    request: adRequestOf(nonPersonalized: nonPersonalized),
    width: width,
  );

  @override
  Widget native(
    AdUnitId unit, {
    required bool nonPersonalized,
    required NativeAdStyle style,
  }) => _NativeView(
    unit: unit,
    request: adRequestOf(nonPersonalized: nonPersonalized),
    style: style,
  );
  // coverage:ignore-end
}

// coverage:ignore-start
// The ad views need the platform and an AdMob account.
class _BannerView extends HookWidget {
  const new({required this.unit, required this.request, required this.width});

  final AdUnitId unit;
  final AdRequest request;
  final double width;

  @override
  Widget build(BuildContext context) {
    final ad = useState<BannerAd?>(null);
    final loaded = useState(false);

    // Creates the ad, and disposes it when the widget goes away or its inputs
    // change: nothing to dispose by hand.
    useEffect(() {
      var disposed = false;
      BannerAd? created;
      Future<void> load() async {
        final size =
            await AdSize.getLargeAnchoredAdaptiveBannerAdSizeWithOrientation(
              Orientation.portrait,
              width.truncate(),
            );
        if (size == null || disposed) return;
        final banner = BannerAd(
          size: size,
          adUnitId: unit.value,
          request: request,
          listener: BannerAdListener(
            onAdLoaded: (_) {
              if (!disposed) loaded.value = true;
            },
            onAdFailedToLoad: (ad, _) => unawaited(ad.dispose()),
          ),
        );
        created = banner;
        ad.value = banner;
        await banner.load();
      }

      unawaited(load());
      return () {
        disposed = true;
        unawaited(created?.dispose());
      };
    }, [unit.value, request.nonPersonalizedAds, width]);

    final current = ad.value;
    if (!loaded.value || current == null) return const SizedBox.shrink();
    return SizedBox(
      width: current.size.width.toDouble(),
      height: current.size.height.toDouble(),
      child: AdWidget(ad: current),
    );
  }
}

class _NativeView extends HookWidget {
  const new({required this.unit, required this.request, required this.style});

  final AdUnitId unit;
  final AdRequest request;
  final NativeAdStyle style;

  @override
  Widget build(BuildContext context) {
    final ad = useState<NativeAd?>(null);
    final loaded = useState(false);

    useEffect(() {
      var disposed = false;
      final created = NativeAd(
        adUnitId: unit.value,
        request: request,
        nativeTemplateStyle: NativeTemplateStyle(
          templateType: switch (style) {
            NativeAdStyle.small => TemplateType.small,
            NativeAdStyle.medium => TemplateType.medium,
          },
        ),
        listener: NativeAdListener(
          onAdLoaded: (_) {
            if (!disposed) loaded.value = true;
          },
          onAdFailedToLoad: (ad, _) => unawaited(ad.dispose()),
        ),
      );
      ad.value = created;
      unawaited(created.load());
      return () {
        disposed = true;
        unawaited(created.dispose());
      };
    }, [unit.value, request.nonPersonalizedAds, style]);

    final current = ad.value;
    if (!loaded.value || current == null) return const SizedBox.shrink();
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: style == NativeAdStyle.small ? 90 : 320,
        maxHeight: style == NativeAdStyle.small ? 200 : 400,
      ),
      child: AdWidget(ad: current),
    );
  }
}
// coverage:ignore-end

/// [AdConsent] over Google's User Messaging Platform (UMP): it shows the
/// consent form where the law requires one (EEA, UK, ...) and tells the ad SDK
/// what the user chose. Configure the form in the AdMob console (Privacy &
/// messaging).
@LazySingleton(as: AdConsent)
final class UmpAdConsent implements AdConsent {
  /// Creates the consent flow.
  new();

  bool _canRequest = false;

  @override
  bool get canRequestAds => _canRequest;

  // coverage:ignore-start
  // Calls into the UMP SDK (system consent form): exercised on a device.

  @override
  Future<bool> gather(AdSettings settings) async {
    final updated = Completer<void>();
    try {
      ConsentInformation.instance.requestConsentInfoUpdate(
        ConsentRequestParameters(
          tagForUnderAgeOfConsent: settings is AdSettingsUnderAge,
        ),
        () async {
          await ConsentForm.loadAndShowConsentFormIfRequired((_) {
            if (!updated.isCompleted) updated.complete();
          });
        },
        (_) {
          if (!updated.isCompleted) updated.complete();
        },
      );
      await updated.future;
      // True from an earlier session even if this update failed.
      _canRequest = await ConsentInformation.instance.canRequestAds();
    } on Object {
      _canRequest = false;
    }
    return _canRequest;
  }

  @override
  Future<bool> get privacyOptionsRequired async {
    try {
      return await ConsentInformation.instance
              .getPrivacyOptionsRequirementStatus() ==
          PrivacyOptionsRequirementStatus.required;
    } on Object {
      return false;
    }
  }

  @override
  Future<Either<AdFailure, Unit>> showPrivacyOptions() async {
    final done = Completer<Either<AdFailure, Unit>>();
    try {
      await ConsentForm.showPrivacyOptionsForm((error) {
        if (!done.isCompleted) {
          done.complete(
            error == null ? right(unit) : left(const AdFailure.failed()),
          );
        }
      });
      return await done.future;
    } on Object {
      return left(const AdFailure.failed());
    }
  }
  // coverage:ignore-end
}

/// [TrackingPermission] over iOS App Tracking Transparency. On other
/// platforms there is nothing to ask and tracking counts as allowed.
@LazySingleton(as: TrackingPermission)
final class AttTrackingPermission implements TrackingPermission {
  /// Creates the permission flow.
  new();

  bool _allowed = false;

  @override
  bool get allowed => _allowed;

  /// Whether [status] allows tracking: authorised, or not applicable on this
  /// OS (nothing to ask).
  static bool allowedBy(TrackingStatus status) => switch (status) {
    TrackingStatus.authorized || TrackingStatus.notSupported => true,
    TrackingStatus.notDetermined ||
    TrackingStatus.restricted ||
    TrackingStatus.denied => false,
  };

  // coverage:ignore-start
  // Calls into the platform's tracking prompt: exercised on a device.

  @override
  Future<bool> request() async {
    try {
      var status = await AppTrackingTransparency.trackingAuthorizationStatus;
      if (status == TrackingStatus.notDetermined) {
        status = await AppTrackingTransparency.requestTrackingAuthorization();
      }
      _allowed = allowedBy(status);
    } on Object {
      _allowed = false;
    }
    return _allowed;
  }
  // coverage:ignore-end
}
