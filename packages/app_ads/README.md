# app_ads

Ads through AdMob ([`google_mobile_ads`](https://pub.dev/packages/google_mobile_ads)),
behind an interface, with the rules that keep an app inside the ad network's
and the stores' policies built in. AdMob is free to integrate (it takes a share
of revenue); the ad SDK is behind `AdSdk`, so another network would be another
adapter.

Optional: the app does not depend on this package until you opt in. 100% test
coverage enforced by `tool/check_packages.dart`, except the thin SDK calls
(`// coverage:ignore`), which need a device and an AdMob account: run the app
with test ads to see them.

## Formats

All six: **banner** (`AdBanner`, adaptive width), **interstitial**,
**rewarded**, **rewarded interstitial**, **app open** and **native**
(`AdNative`, small or medium template).

## Personalised, contextual and children

`AdSettings` says who the ads are for. Each case carries only what is legal for
it, so a children's setting cannot be combined with personalisation:

| Settings | Personalisation | Content rating | Consent form | iOS tracking prompt |
|----------|----------------|----------------|--------------|---------------------|
| `AdSettings.general(personalization:, maxRating:)` | your choice (`personalized` or `nonPersonalized`) | your choice (G to MA) | yes (where required) | only if `personalized` |
| `AdSettings.underAgeOfConsent()` | never | at most PG | no | no |
| `AdSettings.childDirected()` | never | G only | no | no |

Personalised ads are only requested when *all* of these hold: the settings say
so, the user consented (Google's consent form, UMP), and on iOS the user allowed
tracking. Otherwise contextual ads are requested. Children's settings also map
to the SDK's age treatment (`child` / `teen`).

Apps (or screens) aimed at children need more than this setting: follow
[`docs/store/compliance_checklist.md`](../../docs/store/compliance_checklist.md)
and the stores' children's policies (COPPA, Play Families, Apple Kids).

## Rules the service enforces (`DefaultAdsService`)

1. **Ad-free users see no ads.** `AdEntitlement.adsRemoved` is read every time,
   so a purchase takes effect at once (implement it from `app_purchases`).
2. **No request without consent** where it is required.
3. **Test ads outside production**, whatever ids are configured: only Google's
   test units are used unless `AdEnvironment.production`, and `AdUnits` refuses
   Google's test publisher as a "live" id.
4. **Full-screen ads are spaced** (`AdPolicy`, 15 s to 1 h, default 1 min) and
   never stack; the clock starts only when an ad was really shown. Rewarded
   ads are user-initiated, so they are not spaced.
5. **Never blocks or crashes:** every outcome is a value (`AdOutcome`,
   `RewardOutcome`: shown / skipped(reason) / failed). Banners and native ads
   take no space until loaded and none when not allowed, and are labelled
   "Advertisement" for screen readers (the label is required).

## Opt in

1. Add `app_ads` to the app's `pubspec.yaml`.
2. Register what only the app knows:
   ```dart
   @module
   abstract class AdSettingsModule {
     @lazySingleton
     AdSettings get adSettings => const AdSettings.general(
       personalization: AdPersonalization.nonPersonalized, // or personalized
       maxRating: AdContentRating.pg,
     );

     @lazySingleton
     AdUnits get adUnits => AdUnits.create(
       android: {AdFormat.banner: unit('ca-app-pub-.../...')},
       ios: {AdFormat.banner: unit('ca-app-pub-.../...')},
     ).getOrElse((f) => throw StateError('invalid ad units: $f'));

     @lazySingleton
     AdPolicy get adPolicy => AdPolicy.standard;

     @lazySingleton
     AdPlatform get adPlatform => defaultTargetPlatform == TargetPlatform.iOS
         ? AdPlatform.ios : AdPlatform.android;

     @lazySingleton
     AdEnvironment adEnvironment(AppConfig config) => config.environment.isProduction
         ? AdEnvironment.production : AdEnvironment.test;

     // From app_purchases: !owns(removeAds)
     @lazySingleton
     AdEntitlement adEntitlement(PurchaseService purchases) => ...;
   }
   ```
3. List `AppAdsPackageModule` in `externalPackageModulesAfter`, then build.
4. Call `await ads.prepare()` once, at a calm moment after the first frame
   (it may show the consent form), then show ads:
   ```dart
   AdBanner(ads: ads, semanticLabel: context.l10n.advertisement)
   final outcome = await ads.showInterstitial();   // at a natural pause
   final reward = await ads.showRewarded();        // when the user taps "watch"
   ```
5. If `await ads.privacyOptionsRequired`, add a "Privacy settings" entry that
   calls `ads.showPrivacyOptions()` (needed under GDPR rules).

To use your own consent flow (for example from `app_privacy`), register your own
`AdConsent` and `TrackingPermission` instead of the package's.

## Native setup (required)

Per the [`google_mobile_ads` setup](https://pub.dev/packages/google_mobile_ads):

- **Android:** in `AndroidManifest.xml`, inside `<application>`:
  `<meta-data android:name="com.google.android.gms.ads.APPLICATION_ID"
  android:value="ca-app-pub-xxxxxxxxxxxxxxxx~yyyyyyyyyy"/>`. Use Google's sample
  app id `ca-app-pub-3940256099942544~3347511713` until you have your own. Use
  one AdMob app per flavor if flavors have different application ids.
- **iOS:** in `Info.plist`, `GADApplicationIdentifier` (sample
  `ca-app-pub-3940256099942544~1458002511`), the list of `SKAdNetworkItems`
  from Google's docs, and (for personalised ads)
  `NSUserTrackingUsageDescription` with a clear, localized reason.
- **Consent form:** create it in the AdMob console (Privacy & messaging).
- Declare the data the ad SDK collects in the privacy manifest, the App Store
  privacy labels and the Play Data safety form.

Never click your own live ads. Outside production this package only uses test
units, but check that `AdEnvironment` is right in release builds.
