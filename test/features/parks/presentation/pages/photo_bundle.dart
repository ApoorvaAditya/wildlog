import 'dart:convert';

import 'package:flutter/services.dart';

/// The app's assets with a picture of Zion in them, or, without [hasFile],
/// with the picture listed but not there.
class PhotoBundle extends CachingAssetBundle {
  /// Creates the bundle.
  new({required this.hasFile});

  /// Whether the picture's file can be read.
  final bool hasFile;

  static const String _photo = 'assets/parks/photos/zion.jpg';

  /// One pixel.
  static const String _pixel =
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8'
      'z8DwHwAFBQIAX8jx0gAAAABJRU5ErkJggg==';

  @override
  Future<ByteData> load(String key) async {
    if (key == 'AssetManifest.bin') {
      return const StandardMessageCodec().encodeMessage({
        _photo: [
          {'asset': _photo},
        ],
      })!;
    }
    if (key == _photo && hasFile) {
      return ByteData.sublistView(base64Decode(_pixel));
    }
    return await rootBundle.load('missing/$key');
  }
}
