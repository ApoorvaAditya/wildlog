import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class _MockLogger extends Mock implements AppLogger;

enum _Ns implements StorageNamespace {
  a,
  b;

  @override
  String get storageName => name;

  @override
  StorageScope get scope => StorageScope.device;

  @override
  List<StorageMigration> get migrations => const [];
}

class _Factory implements KeyValueStorageFactory {
  final stores = {
    'a': FakeStorage({'k': 'v'}),
    'b': FakeStorage({'k': 'v'}),
  };
  String? failing;

  @override
  Future<KeyValueStorage> open(StorageNamespace namespace) async {
    if (namespace.storageName == failing) throw StateError('disk');
    return stores[namespace.storageName] ?? FakeStorage();
  }
}

class _Eraser implements LocalDataEraser {
  new(this.ok);

  final bool ok;
  int calls = 0;

  @override
  Future<Either<ErasureFailure, Unit>> erase() async {
    calls++;
    return ok ? right(unit) : left(const ErasureFailure.incomplete());
  }
}

void main() {
  group('CompositeLocalDataEraser', () {
    test('succeeds when every eraser does', () async {
      final erasers = [_Eraser(true), _Eraser(true)];
      expect(
        await CompositeLocalDataEraser(erasers).erase(),
        right<ErasureFailure, Unit>(unit),
      );
    });

    test(
      'attempts every eraser even after a failure, then reports it',
      () async {
        final erasers = [_Eraser(false), _Eraser(true), _Eraser(true)];
        expect(
          await CompositeLocalDataEraser(erasers).erase(),
          left<ErasureFailure, Unit>(const ErasureFailure.incomplete()),
        );
        expect(erasers.map((e) => e.calls), [1, 1, 1]);
      },
    );

    test('an empty composite has nothing to erase', () async {
      expect(
        await const CompositeLocalDataEraser([]).erase(),
        right<ErasureFailure, Unit>(unit),
      );
    });
  });

  group('StorageDataEraser', () {
    late _Factory factory;
    late FakeStorage secure;
    late _MockLogger logger;

    StorageDataEraser eraser() => StorageDataEraser(
      factory: factory,
      secure: Some(secure),
      namespaces: _Ns.values,
      logger: logger,
    );

    setUp(() {
      factory = _Factory();
      secure = FakeStorage({'token': 't'});
      logger = _MockLogger();
    });

    test('clears every listed store and the secure storage', () async {
      expect(await eraser().erase(), right<ErasureFailure, Unit>(unit));
      expect(factory.stores['a']!.data, isEmpty);
      expect(factory.stores['b']!.data, isEmpty);
      expect(secure.data, isEmpty);
    });

    test('a store that cannot be opened does not stop the rest', () async {
      factory.failing = 'a';
      expect(
        await eraser().erase(),
        left<ErasureFailure, Unit>(const ErasureFailure.incomplete()),
      );
      expect(factory.stores['a']!.data, isNotEmpty);
      expect(factory.stores['b']!.data, isEmpty);
      expect(secure.data, isEmpty);
      verify(
        () => logger.error(
          any(that: contains('the a store')),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
    });

    test('a store that cannot be cleared is reported', () async {
      factory.stores['a']!.clearFailure = const Some(
        StorageFailure.unavailable(),
      );
      expect(
        await eraser().erase(),
        left<ErasureFailure, Unit>(const ErasureFailure.incomplete()),
      );
      expect(factory.stores['a']!.data, isNotEmpty);
      expect(factory.stores['b']!.data, isEmpty);
      verify(
        () => logger.error(
          any(that: contains('the a store')),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
    });

    test('without secure storage, only the stores are cleared', () async {
      final noSecure = StorageDataEraser(
        factory: factory,
        secure: const None(),
        namespaces: _Ns.values,
        logger: logger,
      );
      expect(await noSecure.erase(), right<ErasureFailure, Unit>(unit));
      expect(factory.stores['a']!.data, isEmpty);
      expect(secure.data, isNotEmpty, reason: 'secure storage is left alone');
    });

    test('a failing secure storage is reported', () async {
      secure.clearFailure = const Some(StorageFailure.unavailable());
      expect(
        await eraser().erase(),
        left<ErasureFailure, Unit>(const ErasureFailure.incomplete()),
      );
      expect(factory.stores['a']!.data, isEmpty);
      verify(
        () => logger.error(
          any(that: contains('secure storage')),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
    });
  });
}
