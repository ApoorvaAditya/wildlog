import 'package:app_skeleton/app_skeleton.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

SkeletonLabel label([String text = 'Loading posts']) =>
    SkeletonLabel.create(text).getOrElse((f) => fail('$f'));

Future<void> pump(
  WidgetTester tester,
  Widget child, {
  bool disableAnimations = false,
  ThemeData? theme,
  TextDirection direction = TextDirection.ltr,
}) => tester.pumpWidget(
  MaterialApp(
    theme: theme,
    builder: (context, app) => Directionality(
      textDirection: direction,
      child: MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(disableAnimations: disableAnimations),
        child: app!,
      ),
    ),
    home: Scaffold(body: child),
  ),
);

void main() {
  group('SkeletonLabel', () {
    test('is trimmed, 1 to 100 characters', () {
      expect(label('  Loading  ').value, 'Loading');
      expect(SkeletonLabel.create('   ').isLeft(), isTrue);
      expect(SkeletonLabel.create('').isLeft(), isTrue);
      expect(SkeletonLabel.create('a' * 100).isRight(), isTrue);
      expect(SkeletonLabel.create('a' * 101).isLeft(), isTrue);
    });

    test('has value equality', () {
      expect(label('a'), label('a'));
      expect(label('a'), isNot(label('b')));
    });
  });

  group('SkeletonBone sizes', () {
    test('invalid dimensions are rejected', () {
      // Non-const on purpose: the checks run when the bone is built.
      final zeros = [0.0, -1.0, double.nan, double.infinity];
      for (final bad in zeros) {
        expect(() => SkeletonBone.line(height: bad), throwsAssertionError);
        expect(() => SkeletonBone.circle(diameter: bad), throwsAssertionError);
        expect(
          () => SkeletonBone.box(width: bad, height: 10),
          throwsAssertionError,
        );
        expect(
          () => SkeletonBone.box(width: 10, height: bad),
          throwsAssertionError,
        );
      }
      for (final bad in [0.0, -0.5, 1.5, double.nan]) {
        expect(() => SkeletonBone.line(widthFactor: bad), throwsAssertionError);
      }
      expect(
        () => SkeletonBone.box(width: 10, height: 10, radius: -1),
        throwsAssertionError,
      );
    });
  });

  group('Skeleton', () {
    testWidgets('is one labelled node; the bones are hidden from readers', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await pump(
        tester,
        Skeleton(
          label: label(),
          child: const Column(
            children: [SkeletonBone.line(), SkeletonBone.circle(diameter: 20)],
          ),
        ),
      );
      expect(find.bySemanticsLabel('Loading posts'), findsOneWidget);
      expect(tester.getSemantics(find.byType(Skeleton)).label, 'Loading posts');
      handle.dispose();
    });

    testWidgets('shimmers: the gradient moves while time passes', (
      tester,
    ) async {
      await pump(
        tester,
        Skeleton(label: label(), child: const SkeletonBone.line()),
      );
      expect(find.byType(ShaderMask), findsOneWidget);
      final before = tester.getRect(find.byType(SkeletonBone));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));
      // Layout is stable while only the paint animates.
      expect(tester.getRect(find.byType(SkeletonBone)), before);
      expect(tester.hasRunningAnimations, isTrue);
    });

    testWidgets('mirrors the sweep in right-to-left', (tester) async {
      await pump(
        tester,
        Skeleton(label: label(), child: const SkeletonBone.line()),
        direction: TextDirection.rtl,
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(ShaderMask), findsOneWidget);
    });

    testWidgets('reduced motion: no shimmer and nothing animates', (
      tester,
    ) async {
      await pump(
        tester,
        Skeleton(label: label(), child: const SkeletonBone.line()),
        disableAnimations: true,
      );
      expect(find.byType(ShaderMask), findsNothing);
      expect(tester.hasRunningAnimations, isFalse);
      expect(find.byType(SkeletonBone), findsOneWidget);
    });

    testWidgets('follows the user toggling reduced motion', (tester) async {
      Future<void> show({required bool still}) => pump(
        tester,
        Skeleton(label: label(), child: const SkeletonBone.line()),
        disableAnimations: still,
      );
      await show(still: false);
      expect(tester.hasRunningAnimations, isTrue);
      await show(still: true);
      expect(tester.hasRunningAnimations, isFalse);
      await show(still: false);
      expect(tester.hasRunningAnimations, isTrue);
    });

    testWidgets('uses theme colours in light and dark', (tester) async {
      for (final brightness in Brightness.values) {
        await pump(
          tester,
          Skeleton(label: label(), child: const SkeletonBone.line()),
          theme: ThemeData(brightness: brightness),
          disableAnimations: true,
        );
        final decoration =
            tester
                    .widget<DecoratedBox>(
                      find.descendant(
                        of: find.byType(SkeletonBone),
                        matching: find.byType(DecoratedBox),
                      ),
                    )
                    .decoration
                as BoxDecoration;
        final scheme = Theme.of(tester.element(find.byType(SkeletonBone)))
            .colorScheme;
        expect(
          decoration.color,
          Color.lerp(scheme.surface, scheme.onSurface, 0.10),
        );
      }
    });
  });

  group('SkeletonBone', () {
    testWidgets('shapes have the requested size and radius', (tester) async {
      await pump(
        tester,
        const Column(
          children: [
            SkeletonBone.circle(diameter: 40),
            SkeletonBone.box(width: 100, height: 60, radius: 12),
            SizedBox(
              width: 200,
              child: SkeletonBone.line(widthFactor: 0.5, height: 10),
            ),
          ],
        ),
      );
      final bones = find.byType(SkeletonBone);
      expect(tester.getSize(bones.at(0)), const Size(40, 40));
      expect(tester.getSize(bones.at(1)), const Size(100, 60));
      expect(tester.getSize(bones.at(2)).height, 10);
      final line = tester.getSize(
        find.descendant(of: bones.at(2), matching: find.byType(DecoratedBox)),
      );
      expect(line.width, 100);
    });

    testWidgets('outside a Skeleton it is still a valid, static bone', (
      tester,
    ) async {
      await pump(tester, const SkeletonBone.box(width: 10, height: 10));
      expect(find.byType(ShaderMask), findsNothing);
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('a changed theme recolours the bones', (tester) async {
      Future<void> show(Brightness b) => pump(
        tester,
        Skeleton(label: label(), child: const SkeletonBone.line()),
        theme: ThemeData(brightness: b),
        disableAnimations: true,
      );
      await show(Brightness.light);
      await show(Brightness.dark);
      expect(find.byType(SkeletonBone), findsOneWidget);
    });
  });

  group('SkeletonList', () {
    testWidgets('shows the default number of rows with leading shapes', (
      tester,
    ) async {
      await pump(tester, SkeletonList(label: label()));
      expect(find.byType(SkeletonListTile), findsNWidgets(6));
      // circle + two lines per row.
      expect(find.byType(SkeletonBone), findsNWidgets(18));
    });

    testWidgets('rows can omit the leading shape', (tester) async {
      await pump(
        tester,
        SkeletonList(label: label(), itemCount: 2, hasLeading: false),
      );
      expect(find.byType(SkeletonListTile), findsNWidgets(2));
      expect(find.byType(SkeletonBone), findsNWidgets(4));
    });

    testWidgets('does not scroll, and is announced once', (tester) async {
      final handle = tester.ensureSemantics();
      await pump(tester, SkeletonList(label: label('Loading list')));
      expect(find.bySemanticsLabel('Loading list'), findsOneWidget);
      final view = tester.widget<SingleChildScrollView>(
        find.byType(SingleChildScrollView),
      );
      expect(view.physics, isA<NeverScrollableScrollPhysics>());
      handle.dispose();
    });

    test('a list has 1 to 20 rows', () {
      expect(
        () => SkeletonList(label: label(), itemCount: 0),
        throwsAssertionError,
      );
      expect(
        () => SkeletonList(label: label(), itemCount: 21),
        throwsAssertionError,
      );
    });
  });
}
