import 'package:app_core/app_core.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/infrastructure/network/secure_storage_access_token_provider.dart';
import 'package:template/infrastructure/storage/flutter_secure_storage_impl.dart';

class _MockFlutterSecureStorage extends Mock implements FlutterSecureStorage;

void main() {
  late _MockFlutterSecureStorage plugin;
  late FlutterSecureStorageImpl storage;

  setUp(() {
    plugin = _MockFlutterSecureStorage();
    storage = FlutterSecureStorageImpl(plugin);
  });

  test('read wraps absent and present values in Option', () async {
    when(() => plugin.read(key: 'a')).thenAnswer((_) async => null);
    when(() => plugin.read(key: 'b')).thenAnswer((_) async => 'secret');
    expect(
      await storage.read('a'),
      right<StorageFailure, Option<String>>(const None()),
    );
    expect(
      await storage.read('b'),
      right<StorageFailure, Option<String>>(const Some('secret')),
    );
  });

  test('write, delete and clear delegate to the plugin', () async {
    when(
      () => plugin.write(
        key: any(named: 'key'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((_) async {});
    when(() => plugin.delete(key: any(named: 'key'))).thenAnswer((_) async {});
    when(() => plugin.deleteAll()).thenAnswer((_) async {});

    expect(await storage.write('k', 'v'), right<StorageFailure, Unit>(unit));
    expect(await storage.delete('k'), right<StorageFailure, Unit>(unit));
    expect(await storage.clear(), right<StorageFailure, Unit>(unit));

    verify(() => plugin.write(key: 'k', value: 'v')).called(1);
    verify(() => plugin.delete(key: 'k')).called(1);
    verify(() => plugin.deleteAll()).called(1);
  });

  test('keychain errors are returned as unavailable, never thrown', () async {
    const unavailable = StorageFailure.unavailable();
    when(() => plugin.read(key: any(named: 'key'))).thenThrow(Exception('x'));
    when(
      () => plugin.write(
        key: any(named: 'key'),
        value: any(named: 'value'),
      ),
    ).thenThrow(Exception('x'));
    when(() => plugin.delete(key: any(named: 'key'))).thenThrow(Exception('x'));
    when(() => plugin.deleteAll()).thenThrow(Exception('x'));

    expect(
      await storage.read('k'),
      left<StorageFailure, Option<String>>(unavailable),
    );
    expect(
      await storage.write('k', 'v'),
      left<StorageFailure, Unit>(unavailable),
    );
    expect(await storage.delete('k'), left<StorageFailure, Unit>(unavailable));
    expect(await storage.clear(), left<StorageFailure, Unit>(unavailable));
  });

  group('SecureStorageAccessTokenProvider', () {
    Future<Option<String>> tokenFor(String? stored) async {
      when(
        () => plugin.read(key: SecureStorageAccessTokenProvider.accessTokenKey),
      ).thenAnswer((_) async => stored);
      final token = await SecureStorageAccessTokenProvider(storage)
          .accessToken();
      return token.map((t) => t.value);
    }

    test('reads the token stored under the agreed key', () async {
      expect(await tokenFor('tkn'), const Some('tkn'));
    });

    test('treats a missing or malformed token as signed out', () async {
      expect(await tokenFor(null), const None());
      expect(await tokenFor(''), const None());
      expect(await tokenFor('has space'), const None());
    });

    test('an unreadable keychain is signed out too', () async {
      when(
        () => plugin.read(key: SecureStorageAccessTokenProvider.accessTokenKey),
      ).thenThrow(Exception('locked'));
      expect(
        await SecureStorageAccessTokenProvider(storage).accessToken(),
        const None(),
      );
    });
  });
}
