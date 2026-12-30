import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../helpers.dart';
import 'parks_test_app.dart';

void main() {
  final loaded = ParksState.loaded(
    overview: overviewOf({'zion': ParkStatus.mostlyComplete}),
  );

  testWidgets('shows the park and its status', (tester) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(loaded),
    );
    expect(find.text('Zion'), findsOneWidget);
    expect(find.text('UT'), findsOneWidget);
    expect(find.text('Established 1919'), findsOneWidget);
    expect(find.text('Best months: Apr, Oct'), findsOneWidget);
    expect(find.text('Your status'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Mostly complete')),
      matchesSemantics(
        label: 'Mostly complete',
        isChecked: true,
        hasCheckedState: true,
        isInMutuallyExclusiveGroup: true,
        hasTapAction: true,
        isFocusable: true,
        hasFocusAction: true,
      ),
    );
  });

  testWidgets('a park with no best months leaves them out', (tester) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'american-samoa'),
      bloc: parksBlocWith(loaded),
    );
    expect(find.textContaining('Best months'), findsNothing);
  });

  testWidgets('choosing a status sets it', (tester) async {
    final bloc = parksBlocWith(loaded);
    await pumpParksPage(tester, const ParkView(parkId: 'zion'), bloc: bloc);
    await tester.tap(find.text('Completed'));
    verify(
      () => bloc.add(
        ParksEvent.statusChanged(
          parkId: parkIdOf('zion'),
          status: ParkStatus.completed,
        ),
      ),
    ).called(1);
  });

  testWidgets('an unknown or invalid park id is not found', (tester) async {
    for (final id in ['acadia', 'Not A Park']) {
      await pumpParksPage(
        tester,
        ParkView(parkId: id),
        bloc: parksBlocWith(loaded),
      );
      expect(find.text("This park isn't in Wildlog."), findsOneWidget);
    }
  });

  testWidgets('shows loading and errors', (tester) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(const ParksState.initial()),
    );
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);

    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(const ParksState.error(ParkFailure.storage())),
    );
    expect(
      find.text("Your park statuses couldn't be read or saved on this device."),
      findsOneWidget,
    );
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpParksPage(
        tester,
        const ParkView(parkId: 'zion'),
        bloc: parksBlocWith(loaded),
        theme: theme,
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
