import 'package:fpdart/fpdart.dart';

/// Reads files bundled with the app (Flutter assets). Never throws.
abstract interface class AssetReader {
  /// The text of the asset at [key] (its path, such as
  /// `assets/parks/us.json`), or `None` when it is missing or unreadable.
  Future<Option<String>> readText(String key);
}
