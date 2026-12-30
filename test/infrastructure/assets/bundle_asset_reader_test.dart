import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/infrastructure/assets/bundle_asset_reader.dart';

final class _Bundle extends CachingAssetBundle {
  new(this.assets);

  final Map<String, String> assets;

  @override
  Future<ByteData> load(String key) => switch (assets[key]) {
    final String text => Future.syncValue(
      ByteData.sublistView(Uint8List.fromList(text.codeUnits)),
    ),
    null => Future<ByteData>.error(StateError('missing $key')),
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('reads an asset as text', () async {
    final reader = BundleAssetReader(_Bundle({'a.json': '{}'}));
    expect(await reader.readText('a.json'), const Some('{}'));
  });

  test('a missing asset is None', () async {
    final reader = BundleAssetReader(_Bundle(const {}));
    expect(await reader.readText('b.json'), const None());
  });

  test('root reads the app bundle', () async {
    expect(
      await BundleAssetReader.root().readText('assets/parks/us.json'),
      isA<Some<String>>(),
    );
  });
}
