import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/app/stream_refresh_listenable.dart';
import 'package:template/infrastructure/session/no_session_status.dart';
import 'package:template/infrastructure/session/session_data_cleaner.dart';
import 'package:template/infrastructure/session/session_module.dart';

class _MockEraser extends Mock implements LocalDataEraser;

class _MockLogger extends Mock implements AppLogger;

final class _Session implements SessionStatus {
  new(this.state);

  final controller = StreamController<SessionState>.broadcast(sync: true);

  @override
  SessionState state;

  @override
  Stream<SessionState> get changes => controller.stream;

  void emit(SessionState next) {
    state = next;
    controller.add(next);
  }
}

SessionState signedIn(String id) => SessionState.signedIn(
  SessionUserId.create(id).getOrElse((f) => fail('$f')),
);

class _Module extends SessionModule;

void main() {
  test('by default nobody is signed in and nothing changes', () async {
    const status = NoSessionStatus();
    expect(status.state, const SessionState.signedOut());
    expect(await status.changes.isEmpty, isTrue);
    expect(_Module().authRoutePolicy(), AuthRoutePolicy.open);
  });

  test('StreamRefreshListenable notifies on every event until disposed', () {
    final controller = StreamController<int>.broadcast(sync: true);
    addTearDown(controller.close);
    final listenable = StreamRefreshListenable(controller.stream);
    var calls = 0;
    listenable.addListener(() => calls++);
    controller
      ..add(1)
      ..add(2);
    expect(calls, 2);
    listenable.dispose();
    controller.add(3);
    expect(calls, 2);
  });

  group('SessionDataCleaner', () {
    late _MockEraser eraser;
    late _MockLogger logger;

    setUp(() {
      eraser = _MockEraser();
      logger = _MockLogger();
      when(eraser.erase).thenAnswer((_) async => right(unit));
    });

    Future<void> settle() => Future<void>.delayed(Duration.zero);

    test('erases when a signed-in user signs out', () async {
      final session = _Session(signedIn('a'));
      final cleaner = SessionDataCleaner(session, eraser, logger);
      addTearDown(cleaner.dispose);
      session.emit(const SessionState.signedOut());
      await settle();
      verify(eraser.erase).called(1);
    });

    test('erases when one user is replaced by another', () async {
      final session = _Session(signedIn('a'));
      final cleaner = SessionDataCleaner(session, eraser, logger);
      addTearDown(cleaner.dispose);
      session.emit(signedIn('b'));
      await settle();
      verify(eraser.erase).called(1);
    });

    test('does not erase on sign-in, or when nothing changed', () async {
      final session = _Session(const SessionState.signedOut());
      final cleaner = SessionDataCleaner(session, eraser, logger);
      addTearDown(cleaner.dispose);
      session
        ..emit(signedIn('a'))
        ..emit(signedIn('a'));
      await settle();
      verifyNever(eraser.erase);
    });

    test('a failed erase is logged', () async {
      when(eraser.erase)
          .thenAnswer((_) async => left(const ErasureFailure.incomplete()));
      final session = _Session(signedIn('a'));
      final cleaner = SessionDataCleaner(session, eraser, logger);
      addTearDown(cleaner.dispose);
      session.emit(const SessionState.signedOut());
      await settle();
      verify(() => logger.error(any())).called(1);
    });
  });
}
