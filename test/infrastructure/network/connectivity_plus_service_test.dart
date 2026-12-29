import 'package:app_core/app_core.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/infrastructure/network/connectivity_plus_service.dart';

class _MockConnectivity extends Mock implements Connectivity;

void main() {
  late _MockConnectivity connectivity;
  late ConnectivityPlusService service;

  setUp(() {
    connectivity = _MockConnectivity();
    service = ConnectivityPlusService(connectivity);
  });

  test('offline only when every interface is none', () async {
    when(() => connectivity.checkConnectivity())
        .thenAnswer((_) async => [ConnectivityResult.none]);
    expect(await service.current(), ConnectivityStatus.offline);

    when(() => connectivity.checkConnectivity()).thenAnswer(
      (_) async => [ConnectivityResult.none, ConnectivityResult.wifi],
    );
    expect(await service.current(), ConnectivityStatus.online);
  });

  test('changes maps and de-duplicates statuses', () {
    when(() => connectivity.onConnectivityChanged).thenAnswer(
      (_) => Stream.fromIterable([
        [ConnectivityResult.wifi],
        [ConnectivityResult.mobile],
        [ConnectivityResult.none],
      ]),
    );
    expect(
      service.changes,
      emitsInOrder([
        ConnectivityStatus.online,
        ConnectivityStatus.offline,
        emitsDone,
      ]),
    );
  });
}
