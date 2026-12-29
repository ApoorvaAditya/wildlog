import 'dart:async';

import 'package:app_ads/app_ads.dart';
import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:mocktail/mocktail.dart';

class _MockLogger extends Mock implements AppLogger;

class _Entitlement implements AdEntitlement {
  @override
  bool adsRemoved = false;
}

class _Consent implements AdConsent {
  bool grants = true;
  bool throws = false;
  int gathered = 0;
  bool optionsRequired = true;
  Either<AdFailure, Unit> optionsResult = right(unit);
  bool _can = false;

  @override
  Future<bool> gather(AdSettings settings) async {
    gathered++;
    if (throws) throw StateError('ump');
    return _can = grants;
  }

  @override
  bool get canRequestAds => _can;

  @override
  Future<bool> get privacyOptionsRequired async => optionsRequired;

  @override
  Future<Either<AdFailure, Unit>> showPrivacyOptions() async => optionsResult;
}

class _Tracking implements TrackingPermission {
  bool grants = true;
  int asked = 0;
  bool _allowed = false;

  @override
  Future<bool> request() async {
    asked++;
    return _allowed = grants;
  }

  @override
  bool get allowed => _allowed;
}

class _Sdk implements AdSdk {
  final calls = <String>[];
  Either<AdFailure, Unit> plain = right(unit);
  Either<AdFailure, Option<RewardGrant>> reward = right(
    const Some((amount: 10, type: 'coins')),
  );
  Completer<void>? hold;
  AdSettings? initialized;

  Future<T> _run<T>(String name, AdUnitId unit, bool np, T result) async {
    calls.add('$name ${unit.value} np=$np');
    await hold?.future;
    return result;
  }

  @override
  Future<void> initialize(AdSettings settings) async => initialized = settings;

  @override
  Future<Either<AdFailure, Unit>> showInterstitial(
    AdUnitId unit, {
    required bool nonPersonalized,
  }) => _run('interstitial', unit, nonPersonalized, plain);

  @override
  Future<Either<AdFailure, Unit>> showAppOpen(
    AdUnitId unit, {
    required bool nonPersonalized,
  }) => _run('appOpen', unit, nonPersonalized, plain);

  @override
  Future<Either<AdFailure, Option<RewardGrant>>> showRewarded(
    AdUnitId unit, {
    required bool nonPersonalized,
  }) => _run('rewarded', unit, nonPersonalized, reward);

  @override
  Future<Either<AdFailure, Option<RewardGrant>>> showRewardedInterstitial(
    AdUnitId unit, {
    required bool nonPersonalized,
  }) => _run('rewardedInterstitial', unit, nonPersonalized, reward);

  @override
  Widget banner(
    AdUnitId unit, {
    required bool nonPersonalized,
    required double width,
  }) => Text('banner ${unit.value} np=$nonPersonalized w=${width.round()}');

  @override
  Widget native(
    AdUnitId unit, {
    required bool nonPersonalized,
    required NativeAdStyle style,
  }) => Text('native ${unit.value} ${style.name}');
}

AdUnitId unitId(String id) => AdUnitId.create(id).getOrElse((f) => fail('$f'));

AdUnits liveUnits() => AdUnits.create(
  android: {
    AdFormat.banner: unitId('ca-app-pub-1111111111111111/1111111111'),
    AdFormat.interstitial: unitId('ca-app-pub-1111111111111111/2222222222'),
    AdFormat.rewarded: unitId('ca-app-pub-1111111111111111/3333333333'),
  },
  ios: {
    AdFormat.banner: unitId('ca-app-pub-1111111111111111/4444444444'),
    AdFormat.interstitial: unitId('ca-app-pub-1111111111111111/5555555555'),
    AdFormat.rewarded: unitId('ca-app-pub-1111111111111111/6666666666'),
  },
).getOrElse((f) => fail('$f'));

void main() {
  group('AdUnitId', () {
    test('has the AdMob shape', () {
      expect(
        unitId('ca-app-pub-1234567890123456/1234567890').value,
        isNotEmpty,
      );
      for (final bad in [
        '',
        'ca-app-pub-123/456',
        'ca-app-pub-1234567890123456~1234567890',
        'ca-app-pub-1234567890123456/123456789',
        'x ca-app-pub-1234567890123456/1234567890',
      ]) {
        expect(AdUnitId.create(bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('Google test units exist for every format and platform', () {
      final seen = <String>{};
      for (final format in AdFormat.values) {
        for (final platform in AdPlatform.values) {
          final unit = AdUnitId.testUnit(format, platform);
          expect(AdUnitId.create(unit.value).isRight(), isTrue);
          expect(unit.value, startsWith('ca-app-pub-3940256099942544/'));
          seen.add(unit.value);
        }
      }
      expect(
        seen,
        hasLength(AdFormat.values.length * AdPlatform.values.length),
      );
    });
  });

  group('AdUnits', () {
    test('refuses Google test units posing as live ones', () {
      expect(
        AdUnits.create(
          android: {
            AdFormat.banner: AdUnitId.testUnit(
              AdFormat.banner,
              AdPlatform.android,
            ),
          },
        ).isLeft(),
        isTrue,
      );
      expect(
        AdUnits.create(
          ios: {
            AdFormat.native: AdUnitId.testUnit(AdFormat.native, AdPlatform.ios),
          },
        ).isLeft(),
        isTrue,
      );
    });

    test('outside production only test units are used, configured or not', () {
      for (final platform in AdPlatform.values) {
        for (final format in AdFormat.values) {
          expect(
            liveUnits().resolve(format, platform, AdEnvironment.test),
            Some(AdUnitId.testUnit(format, platform)),
          );
        }
      }
    });

    test('in production the configured unit is used, or none', () {
      final units = liveUnits();
      expect(
        units.resolve(
          AdFormat.banner,
          AdPlatform.android,
          AdEnvironment.production,
        ),
        Some(unitId('ca-app-pub-1111111111111111/1111111111')),
      );
      expect(
        units.resolve(
          AdFormat.banner,
          AdPlatform.ios,
          AdEnvironment.production,
        ),
        Some(unitId('ca-app-pub-1111111111111111/4444444444')),
      );
      expect(
        units.resolve(
          AdFormat.native,
          AdPlatform.android,
          AdEnvironment.production,
        ),
        const None(),
      );
    });

    test('is unmodifiable', () {
      expect(
        () => liveUnits().android[AdFormat.native] = AdUnitId.testUnit(
          AdFormat.native,
          AdPlatform.android,
        ),
        throwsUnsupportedError,
      );
    });
  });

  group('AdPolicy', () {
    test('the gap is 15 seconds to 1 hour', () {
      expect(AdPolicy.create(const Duration(seconds: 14)).isLeft(), isTrue);
      expect(AdPolicy.create(const Duration(seconds: 15)).isRight(), isTrue);
      expect(AdPolicy.create(const Duration(hours: 1)).isRight(), isTrue);
      expect(
        AdPolicy.create(const Duration(hours: 1, seconds: 1)).isLeft(),
        isTrue,
      );
      expect(AdPolicy.standard.minGap, const Duration(minutes: 1));
    });
  });

  group('SDK mappings', () {
    test('request rules follow the audience', () {
      final general = GoogleMobileAdsSdk.requestConfigurationOf(
        const AdSettings.general(
          personalization: AdPersonalization.personalized,
          maxRating: AdContentRating.t,
        ),
      );
      expect(general.maxAdContentRating, MaxAdContentRating.t);
      expect(
        general.ageRestrictedTreatment,
        AgeRestrictedTreatment.unspecified,
      );

      final under = GoogleMobileAdsSdk.requestConfigurationOf(
        const AdSettings.underAgeOfConsent(),
      );
      expect(under.maxAdContentRating, MaxAdContentRating.pg);
      expect(under.ageRestrictedTreatment, AgeRestrictedTreatment.teen);

      final child = GoogleMobileAdsSdk.requestConfigurationOf(
        const AdSettings.childDirected(),
      );
      expect(child.maxAdContentRating, MaxAdContentRating.g);
      expect(child.ageRestrictedTreatment, AgeRestrictedTreatment.child);
    });

    test('every content rating maps', () {
      expect(
        {
          for (final r in AdContentRating.values)
            r: GoogleMobileAdsSdk.requestConfigurationOf(
              AdSettings.general(
                personalization: AdPersonalization.nonPersonalized,
                maxRating: r,
              ),
            ).maxAdContentRating,
        },
        {
          AdContentRating.g: 'G',
          AdContentRating.pg: 'PG',
          AdContentRating.t: 'T',
          AdContentRating.ma: 'MA',
        },
      );
    });

    test('a request asks for contextual ads only when told to', () {
      expect(
        GoogleMobileAdsSdk.adRequestOf(nonPersonalized: true)
            .nonPersonalizedAds,
        isTrue,
      );
      expect(
        GoogleMobileAdsSdk.adRequestOf(nonPersonalized: false)
            .nonPersonalizedAds,
        isFalse,
      );
    });

    test('only an authorised (or not applicable) tracking status allows', () {
      expect(
        {
          for (final s in TrackingStatus.values)
            s: AttTrackingPermission.allowedBy(s),
        },
        {
          TrackingStatus.authorized: true,
          TrackingStatus.notSupported: true,
          TrackingStatus.notDetermined: false,
          TrackingStatus.restricted: false,
          TrackingStatus.denied: false,
        },
      );
    });

    test('the consent and tracking adapters start closed', () {
      expect(UmpAdConsent().canRequestAds, isFalse);
      expect(AttTrackingPermission().allowed, isFalse);
    });
  });

  group('DefaultAdsService', () {
    late _Entitlement entitlement;
    late _Consent consent;
    late _Tracking tracking;
    late _Sdk sdk;
    late _MockLogger logger;
    late FakeClock clock;

    setUp(() {
      entitlement = _Entitlement();
      consent = _Consent();
      tracking = _Tracking();
      sdk = _Sdk();
      logger = _MockLogger();
      clock = FakeClock(DateTime(2025));
    });

    DefaultAdsService service({
      AdSettings settings = const AdSettings.general(
        personalization: AdPersonalization.personalized,
        maxRating: AdContentRating.pg,
      ),
      AdPlatform platform = AdPlatform.android,
      AdEnvironment environment = AdEnvironment.production,
      AdPolicy policy = AdPolicy.standard,
    }) => DefaultAdsService.startWith(
      settings,
      liveUnits(),
      policy,
      platform,
      environment,
      entitlement,
      consent,
      tracking,
      sdk,
      logger,
      clock: clock,
    );

    Future<DefaultAdsService> ready({
      AdSettings settings = const AdSettings.general(
        personalization: AdPersonalization.personalized,
        maxRating: AdContentRating.pg,
      ),
      AdPlatform platform = AdPlatform.android,
      AdEnvironment environment = AdEnvironment.production,
      AdPolicy policy = AdPolicy.standard,
    }) async {
      final s = service(
        settings: settings,
        platform: platform,
        environment: environment,
        policy: policy,
      );
      await s.prepare();
      return s;
    }

    test('the production constructor takes the clock it is given', () async {
      final s = DefaultAdsService.start(
        const AdSettings.childDirected(),
        liveUnits(),
        AdPolicy.standard,
        AdPlatform.android,
        AdEnvironment.test,
        entitlement,
        consent,
        tracking,
        sdk,
        logger,
        const SystemClock(),
      );
      await s.prepare();
      expect(await s.showInterstitial(), const AdOutcome.shown());
      expect(
        await s.showInterstitial(),
        const AdOutcome.skipped(AdSkipReason.tooSoon),
      );
    });

    group('prepare', () {
      test(
        'collects consent, asks to track on iOS, then starts the SDK',
        () async {
          final s = service(platform: AdPlatform.ios);
          expect(await s.prepare(), isTrue);
          expect([consent.gathered, tracking.asked], [1, 1]);
          expect(sdk.initialized, s.settings);
        },
      );

      test('does not ask to track off iOS, or for contextual ads', () async {
        await service().prepare();
        expect(tracking.asked, 0);
        await service(
          settings: const AdSettings.general(
            personalization: AdPersonalization.nonPersonalized,
            maxRating: AdContentRating.g,
          ),
          platform: AdPlatform.ios,
        ).prepare();
        expect(tracking.asked, 0);
      });

      test('children get no consent form and no tracking prompt', () async {
        for (final settings in const [
          AdSettings.childDirected(),
          AdSettings.underAgeOfConsent(),
        ]) {
          final s = service(settings: settings, platform: AdPlatform.ios);
          expect(await s.prepare(), isTrue);
        }
        expect([consent.gathered, tracking.asked], [0, 0]);
        expect(sdk.initialized, const AdSettings.underAgeOfConsent());
      });

      test('without consent the SDK is not started', () async {
        consent.grants = false;
        final s = service();
        expect(await s.prepare(), isFalse);
        expect(sdk.initialized, isNull);
      });

      test('a failing consent flow is logged and leaves ads off', () async {
        consent.throws = true;
        final s = service();
        expect(await s.prepare(), isFalse);
        verify(
          () => logger.error(
            any(),
            error: any(named: 'error'),
            stackTrace: any(named: 'stackTrace'),
          ),
        ).called(1);
      });
    });

    group('permission', () {
      test('nothing is allowed before prepare', () {
        expect(
          service().permission(AdFormat.banner),
          const AdPermission.blocked(AdSkipReason.noConsent),
        );
      });

      test('users who removed ads see none', () async {
        final s = await ready();
        entitlement.adsRemoved = true;
        for (final format in AdFormat.values) {
          expect(
            s.permission(format),
            const AdPermission.blocked(AdSkipReason.adFree),
          );
        }
      });

      test('without consent nothing is allowed', () async {
        consent.grants = false;
        final s = await ready();
        expect(
          s.permission(AdFormat.interstitial),
          const AdPermission.blocked(AdSkipReason.noConsent),
        );
      });

      test('a format with no live unit is not shown in production', () async {
        final s = await ready();
        expect(
          s.permission(AdFormat.native),
          const AdPermission.blocked(AdSkipReason.notConfigured),
        );
      });

      test('outside production a test unit is used for every format', () async {
        final s = await ready(environment: AdEnvironment.test);
        for (final format in AdFormat.values) {
          final permission = s.permission(format);
          expect(permission, isA<AdAllowed>());
          expect(
            (permission as AdAllowed).unit,
            AdUnitId.testUnit(format, AdPlatform.android),
          );
        }
      });

      test('personalised ads need iOS tracking permission', () async {
        tracking.grants = false;
        final denied = await ready(platform: AdPlatform.ios);
        expect(
          (denied.permission(AdFormat.banner) as AdAllowed).nonPersonalized,
          isTrue,
        );
        tracking.grants = true;
        final allowed = await ready(platform: AdPlatform.ios);
        expect(
          (allowed.permission(AdFormat.banner) as AdAllowed).nonPersonalized,
          isFalse,
        );
      });

      test('Android personalised ads need no tracking prompt', () async {
        final s = await ready();
        expect(
          (s.permission(AdFormat.banner) as AdAllowed).nonPersonalized,
          isFalse,
        );
      });

      test(
        'a contextual setting, and children, never get personalised ads',
        () async {
          for (final settings in const [
            AdSettings.general(
              personalization: AdPersonalization.nonPersonalized,
              maxRating: AdContentRating.g,
            ),
            AdSettings.underAgeOfConsent(),
            AdSettings.childDirected(),
          ]) {
            final s = await ready(settings: settings);
            expect(
              (s.permission(AdFormat.banner) as AdAllowed).nonPersonalized,
              isTrue,
              reason: '$settings',
            );
          }
        },
      );
    });

    group('full-screen ads', () {
      test('an interstitial is shown with its unit', () async {
        final s = await ready();
        expect(await s.showInterstitial(), const AdOutcome.shown());
        expect(
          sdk.calls.single,
          startsWith('interstitial ca-app-pub-1111111111111111/2222222222'),
        );
      });

      test('skips for each reason without touching the SDK', () async {
        consent.grants = false;
        expect(
          await (await ready()).showInterstitial(),
          const AdOutcome.skipped(AdSkipReason.noConsent),
        );
        consent.grants = true;
        final s = await ready();
        entitlement.adsRemoved = true;
        expect(
          await s.showAppOpen(),
          const AdOutcome.skipped(AdSkipReason.adFree),
        );
        entitlement.adsRemoved = false;
        expect(
          await s.showAppOpen(),
          const AdOutcome.skipped(AdSkipReason.notConfigured),
        );
        expect(sdk.calls, isEmpty);
      });

      test(
        'are spaced by the policy, counted from when one was shown',
        () async {
          final s = await ready();
          expect(await s.showInterstitial(), const AdOutcome.shown());
          clock.advance(const Duration(seconds: 59));
          expect(
            await s.showInterstitial(),
            const AdOutcome.skipped(AdSkipReason.tooSoon),
          );
          clock.advance(const Duration(seconds: 1));
          expect(await s.showInterstitial(), const AdOutcome.shown());
          expect(sdk.calls, hasLength(2));
        },
      );

      test('a failed or empty load does not start the spacing clock', () async {
        final s = await ready();
        sdk.plain = left(const AdFailure.noAd());
        expect(
          await s.showInterstitial(),
          const AdOutcome.failed(AdFailure.noAd()),
        );
        sdk.plain = left(const AdFailure.failed());
        expect(
          await s.showInterstitial(),
          const AdOutcome.failed(AdFailure.failed()),
        );
        sdk.plain = right(unit);
        expect(await s.showInterstitial(), const AdOutcome.shown());
      });

      test('two full-screen ads never stack', () async {
        final s = await ready();
        sdk.hold = Completer<void>();
        final first = s.showInterstitial();
        await Future<void>.delayed(Duration.zero);
        expect(
          await s.showRewarded(),
          const RewardOutcome.skipped(AdSkipReason.alreadyShowing),
        );
        sdk.hold!.complete();
        expect(await first, const AdOutcome.shown());
      });

      test('app-open ads share the spacing with interstitials', () async {
        final s = await ready(environment: AdEnvironment.test);
        expect(await s.showAppOpen(), const AdOutcome.shown());
        expect(
          await s.showInterstitial(),
          const AdOutcome.skipped(AdSkipReason.tooSoon),
        );
      });

      test('a custom gap is respected', () async {
        final policy = AdPolicy.create(const Duration(seconds: 15))
            .getOrElse((f) => fail('$f'));
        final s = await ready(policy: policy);
        await s.showInterstitial();
        clock.advance(const Duration(seconds: 15));
        expect(await s.showInterstitial(), const AdOutcome.shown());
      });
    });

    group('rewarded ads', () {
      test('earning the reward grants it', () async {
        final s = await ready();
        expect(
          await s.showRewarded(),
          const RewardOutcome.earned(amount: 10, type: 'coins'),
        );
      });

      test('closing early is a dismissal, not a reward', () async {
        final s = await ready();
        sdk.reward = right(const None());
        expect(await s.showRewarded(), const RewardOutcome.dismissed());
      });

      test('failures are typed', () async {
        final s = await ready();
        sdk.reward = left(const AdFailure.noAd());
        expect(
          await s.showRewarded(),
          const RewardOutcome.failed(AdFailure.noAd()),
        );
      });

      test(
        'user-chosen rewarded ads are not spaced, interstitial rewards are',
        () async {
          final s = await ready(environment: AdEnvironment.test);
          expect(await s.showRewarded(), isA<RewardEarned>());
          expect(await s.showRewarded(), isA<RewardEarned>());
          expect(await s.showRewardedInterstitial(), isA<RewardEarned>());
          expect(
            await s.showRewardedInterstitial(),
            const RewardOutcome.skipped(AdSkipReason.tooSoon),
          );
        },
      );

      test('an unmet requirement skips it', () async {
        entitlement.adsRemoved = true;
        final s = await ready();
        expect(
          await s.showRewarded(),
          const RewardOutcome.skipped(AdSkipReason.adFree),
        );
      });
    });

    group('widgets', () {
      testWidgets('a banner and a native ad are built when allowed', (
        tester,
      ) async {
        final s = await ready(environment: AdEnvironment.test);
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Column(
              children: [
                SizedBox(
                  width: 320,
                  child: AdBanner(ads: s, semanticLabel: 'Advertisement'),
                ),
                AdNative(
                  ads: s,
                  semanticLabel: 'Advertisement',
                  style: NativeAdStyle.small,
                ),
              ],
            ),
          ),
        );
        expect(
          find.textContaining('banner ca-app-pub-3940256099942544'),
          findsOneWidget,
        );
        expect(find.textContaining('w=320'), findsOneWidget);
        expect(find.textContaining('native'), findsOneWidget);
        expect(find.textContaining('small'), findsOneWidget);
      });

      testWidgets('nothing is built when ads are not allowed', (tester) async {
        entitlement.adsRemoved = true;
        final s = await ready();
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Column(
              children: [
                AdBanner(ads: s, semanticLabel: 'Advertisement'),
                AdNative(ads: s, semanticLabel: 'Advertisement'),
              ],
            ),
          ),
        );
        expect(find.textContaining('banner'), findsNothing);
        expect(find.textContaining('native'), findsNothing);
      });

      testWidgets('the ad is labelled for screen readers', (tester) async {
        final handle = tester.ensureSemantics();
        final s = await ready(environment: AdEnvironment.test);
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              width: 320,
              child: AdBanner(ads: s, semanticLabel: 'Advertisement'),
            ),
          ),
        );
        final labelled = find.byWidgetPredicate(
          (w) => w is Semantics && w.properties.label == 'Advertisement',
        );
        expect(labelled, findsOneWidget);
        expect(tester.getSemantics(labelled).label, contains('Advertisement'));
        handle.dispose();
      });

      testWidgets('an unbounded width falls back to the screen width', (
        tester,
      ) async {
        final s = await ready(environment: AdEnvironment.test);
        tester.view
          ..physicalSize = const Size(700, 900)
          ..devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(size: Size(700, 900)),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: AdBanner(ads: s, semanticLabel: 'Advertisement'),
              ),
            ),
          ),
        );
        expect(find.textContaining('w=700'), findsOneWidget);
      });

      test('the label cannot be blank', () async {
        final s = await ready();
        expect(
          () => AdBanner(ads: s, semanticLabel: ' '),
          throwsAssertionError,
        );
        expect(() => AdNative(ads: s, semanticLabel: ''), throwsAssertionError);
      });
    });

    group('privacy options', () {
      test(
        'are offered when consent applies and the platform says so',
        () async {
          final s = service();
          expect(await s.privacyOptionsRequired, isTrue);
          consent.optionsRequired = false;
          expect(await s.privacyOptionsRequired, isFalse);
        },
      );

      test('are never offered to children', () async {
        for (final settings in const [
          AdSettings.childDirected(),
          AdSettings.underAgeOfConsent(),
        ]) {
          expect(
            await service(settings: settings).privacyOptionsRequired,
            isFalse,
          );
        }
      });

      test('showing the form passes the result through', () async {
        final s = service();
        expect(await s.showPrivacyOptions(), right<AdFailure, Unit>(unit));
        consent.optionsResult = left(const AdFailure.failed());
        expect(
          await s.showPrivacyOptions(),
          left<AdFailure, Unit>(const AdFailure.failed()),
        );
      });
    });

    test('every outcome type is handled by an exhaustive switch', () {
      String name(AdOutcome o) => switch (o) {
        AdShown() => 'shown',
        AdSkipped() => 'skipped',
        AdFailedOutcome() => 'failed',
      };
      String failure(AdFailure f) => switch (f) {
        AdNoAd() => 'noAd',
        AdFailed() => 'failed',
      };
      String reward(RewardOutcome o) => switch (o) {
        RewardEarned() => 'earned',
        RewardDismissed() => 'dismissed',
        RewardSkipped() => 'skipped',
        RewardFailed() => 'failed',
      };
      expect(name(const AdOutcome.shown()), 'shown');
      expect(failure(const AdFailure.noAd()), 'noAd');
      expect(reward(const RewardOutcome.dismissed()), 'dismissed');
    });
  });

  test('the micro-package marker exists for the generator', initAdsPackage);
}
