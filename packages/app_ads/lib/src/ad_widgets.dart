import 'package:app_ads/src/ad_gateways.dart';
import 'package:app_ads/src/ads_service.dart';
import 'package:flutter/widgets.dart';

/// A banner ad that fills the width it is given, labelled for screen readers.
/// It takes no space until an ad has loaded, and nothing at all when banners
/// are not allowed (ad-free, no consent, not configured).
///
/// [semanticLabel] is required and must not be blank (use a localized
/// "Advertisement"): an ad cannot be silent to screen readers or mistaken for
/// content.
class AdBanner extends StatelessWidget {
  /// Creates the banner.
  new({required this.ads, required this.semanticLabel, super.key})
    : assert(
        semanticLabel.trim().isNotEmpty,
        'semanticLabel must not be blank',
      );

  /// The ads service.
  final AdsService ads;

  /// Localized "Advertisement".
  final String semanticLabel;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Semantics(
      container: true,
      label: semanticLabel,
      child: Center(
        child: ads.banner(
          width: constraints.hasBoundedWidth
              ? constraints.maxWidth
              : MediaQuery.sizeOf(context).width,
        ),
      ),
    ),
  );
}

/// A native ad drawn in a compact or card style, labelled for screen readers.
/// Takes no space when not allowed or not loaded. Place it where content of
/// that size fits, for example inside a list.
class AdNative extends StatelessWidget {
  /// Creates the native ad.
  new({
    required this.ads,
    required this.semanticLabel,
    this.style = NativeAdStyle.medium,
    super.key,
  }) : assert(
         semanticLabel.trim().isNotEmpty,
         'semanticLabel must not be blank',
       );

  /// The ads service.
  final AdsService ads;

  /// Localized "Advertisement".
  final String semanticLabel;

  /// Compact row or card.
  final NativeAdStyle style;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: semanticLabel,
    child: ads.native(style: style),
  );
}
