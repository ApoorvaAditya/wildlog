import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppAdsPackageModule`. It registers `AdsService`, `AdSdk` (AdMob),
/// `AdConsent` (Google's consent form) and `TrackingPermission` (iOS), and
/// needs what only the app knows: `AdSettings`, `AdUnits`, `AdPolicy`,
/// `AdPlatform`, `AdEnvironment` and `AdEntitlement`, plus the app's
/// `AppLogger`. List it in `externalPackageModulesAfter`.
///
/// To use another consent flow (for example one built on `app_privacy`),
/// register your own `AdConsent` and leave `UmpAdConsent` out by not using
/// this module's registration for it (see the README).
@InjectableInit.microPackage()
void initAdsPackage() {}
