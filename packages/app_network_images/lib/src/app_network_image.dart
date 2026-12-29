import 'package:app_core/app_core.dart';
import 'package:app_network_images/src/image_semantics.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:material_ui/material_ui.dart';

/// A network image cached on disk, with a themed placeholder and error state.
///
/// [url] is an [HttpUrl] (no relative or non-http URLs) and [semantics] is
/// mandatory (described or explicitly decorative).
class AppNetworkImage extends StatelessWidget {
  /// Creates the image.
  const new({
    required this.url,
    required this.semantics,
    this.width,
    this.height,
    this.fit,
    this.cacheManager,
    super.key,
  });

  /// Where to load the image from.
  final HttpUrl url;

  /// How screen readers treat the image.
  final ImageSemantics semantics;

  /// Optional width.
  final double? width;

  /// Optional height.
  final double? height;

  /// How the image fills its box.
  final BoxFit? fit;

  /// Overrides the default disk cache (tests, custom retention).
  final BaseCacheManager? cacheManager;

  @override
  Widget build(BuildContext context) {
    final image = CachedNetworkImage(
      imageUrl: url.toString(),
      width: width,
      height: height,
      fit: fit,
      cacheManager: cacheManager,
      placeholder: (_, _) =>
          const Center(child: CircularProgressIndicator.adaptive()),
      errorWidget: (context, _, _) => Center(
        child: Icon(
          Icons.broken_image_outlined,
          color: Theme.of(context).colorScheme.error,
        ),
      ),
    );
    return switch (semantics) {
      DescribedImage(:final description) => Semantics(
        image: true,
        label: description,
        excludeSemantics: true,
        child: image,
      ),
      DecorativeImage() => ExcludeSemantics(child: image),
    };
  }
}
