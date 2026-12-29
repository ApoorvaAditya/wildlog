import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/presentation/bloc/{{name.snakeCase()}}_bloc.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/presentation/pages/{{name.snakeCase()}}_view.dart';
import 'package:{{package}}/theme/app_theme.dart';

import '../../../helpers/pump_app.dart';
import '../helpers.dart';

class _MockBloc extends MockBloc<{{name.pascalCase()}}Event, {{name.pascalCase()}}State> implements {{name.pascalCase()}}Bloc {}

void main() {
  late _MockBloc bloc;

  setUp(() => bloc = _MockBloc());

  Future<void> pump(WidgetTester tester, {{name.pascalCase()}}State state, {ThemeData? theme}) {
    when(() => bloc.state).thenReturn(state);
    return tester.pumpApp(
      BlocProvider<{{name.pascalCase()}}Bloc>.value(value: bloc, child: const {{name.pascalCase()}}View()),
      theme: theme,
    );
  }

  testWidgets('shows the saved title', (tester) async {
    await pump(tester, {{name.pascalCase()}}State.loaded({{name.camelCase()}}Of('Hello')));
    expect(find.text('Hello'), findsOneWidget);
  });

  testWidgets('save is enabled only for a valid title', (tester) async {
    await pump(tester, const {{name.pascalCase()}}State.empty());
    FilledButton save() => tester.widget<FilledButton>(find.byType(FilledButton));

    expect(save().onPressed, isNull);
    await tester.enterText(find.byType(TextField), '   ');
    await tester.pump();
    expect(save().onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'New');
    await tester.pump();
    await tester.tap(find.byType(FilledButton));
    verify(() => bloc.add({{name.pascalCase()}}Event.saved({{name.camelCase()}}TitleOf('New')))).called(1);
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, {{name.pascalCase()}}State.loaded({{name.camelCase()}}Of('Hello')), theme: theme);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
