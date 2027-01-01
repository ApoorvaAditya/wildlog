import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/widgets/visited_status_listener.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';

import '../../../visits/helpers.dart';
import '../../helpers.dart';
import '../pages/parks_test_app.dart';

void main() {
  final marked = ParksEvent.statusChanged(
    parkId: parkIdOf('zion'),
    status: ParkStatus.needToGoBack,
  );

  Future<void> pump(WidgetTester tester, ParksBloc parks, VisitsBloc visits) =>
      tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<ParksBloc>.value(value: parks),
            BlocProvider<VisitsBloc>.value(value: visits),
          ],
          child: const VisitedStatusListener(child: SizedBox()),
        ),
      );

  setUpAll(() => registerFallbackValue(const ParksEvent.started()));

  testWidgets('a visit to a park not visited yet marks it', (tester) async {
    final parks = parksBlocWith(loadedOf({'yosemite': ParkStatus.completed}));
    await pump(
      tester,
      parks,
      visitsBlocWith(
        const VisitsState.loaded(visits: []),
        stream: Stream.value(
          VisitsState.loaded(
            visits: [
              visitOf(),
              visitOf(id: 2, park: 'yosemite'),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    // The status the user chose for the other park stays.
    verify(() => parks.add(marked)).called(1);
    verifyNever(() => parks.add(any()));
  });

  testWidgets('visits that were loaded before the parks count too', (
    tester,
  ) async {
    final states = StreamController<ParksState>();
    addTearDown(states.close);
    final parks = parksBlocWith(
      const ParksState.loading(),
      stream: states.stream,
    );
    await pump(
      tester,
      parks,
      visitsBlocWith(
        const VisitsState.loading(),
        stream: Stream.value(VisitsState.loaded(visits: [visitOf()])),
      ),
    );
    await tester.pump();
    verifyNever(() => parks.add(any()));
    states.add(loadedOf());
    await tester.pump();
    verify(() => parks.add(marked)).called(1);

    // Not again when a status changes.
    states.add(loadedOf({'zion': ParkStatus.needToGoBack}));
    await tester.pump();
    verifyNever(() => parks.add(any()));
  });
}
