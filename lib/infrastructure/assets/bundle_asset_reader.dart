import 'package:app_core/app_core.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// [AssetReader] over a Flutter [AssetBundle] (the app's own bundle in
/// production). The only place that touches the bundle: a failed load is
/// returned as `None`.
@LazySingleton(as: AssetReader)
final class BundleAssetReader implements AssetReader {
  /// Creates a reader over [_bundle].
  new(this._bundle);

  /// Reads the app's own bundle.
  @factoryMethod
  new root() : this(rootBundle);

  final AssetBundle _bundle;

  @override
  Future<Option<String>> readText(String key) =>
      TaskOption.tryCatch(() => _bundle.loadString(key)).run();
}
