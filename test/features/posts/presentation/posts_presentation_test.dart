import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/di/injection.dart';
import 'package:template/features/posts/application/get_posts.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/domain/failures/posts_failure.dart';
import 'package:template/features/posts/presentation/bloc/posts_bloc.dart';
import 'package:template/features/posts/presentation/pages/posts_page.dart';
import 'package:template/features/posts/presentation/pages/posts_view.dart';
import 'package:template/theme/app_theme.dart';

import '../../../helpers/pump_app.dart';
import '../helpers.dart';

class _MockGetPosts extends Mock implements GetPosts;

class _MockPostsBloc extends MockBloc<PostsEvent, PostsState>
    implements PostsBloc;

PostsState _loaded(List<Post> posts) => PostsState.loaded(
  NonEmptyList.fromList(posts).getOrElse(() => fail('expected posts')),
);

final saved = DateTime(2025, 3, 14);

void main() {
  group('PostsBloc', () {
    late _MockGetPosts getPosts;

    setUp(() => getPosts = _MockGetPosts());

    blocTest<PostsBloc, PostsState>(
      'started with posts emits [loading, loaded]',
      setUp: () =>
          when(() => getPosts(const NoParams()))
              .thenAnswer((_) async => right(Cached.fresh([postOf(1, 'a')]))),
      build: () => PostsBloc(getPosts),
      act: (bloc) => bloc.add(const PostsEvent.started()),
      expect: () => [
        const PostsState.loading(),
        _loaded([postOf(1, 'a')]),
      ],
    );

    blocTest<PostsBloc, PostsState>(
      'a saved copy emits [loading, offline] with when it was saved',
      setUp: () => when(
        () => getPosts(const NoParams()),
      ).thenAnswer((_) async => right(Cached.stale([postOf(1, 'a')], saved))),
      build: () => PostsBloc(getPosts),
      act: (bloc) => bloc.add(const PostsEvent.started()),
      expect: () => [
        const PostsState.loading(),
        PostsState.offline(
          NonEmptyList.fromList([postOf(1, 'a')]).getOrElse(() => fail('')),
          saved,
        ),
      ],
    );

    blocTest<PostsBloc, PostsState>(
      'an empty saved copy is just empty',
      setUp: () => when(() => getPosts(const NoParams()))
          .thenAnswer((_) async => right(Cached.stale(const <Post>[], saved))),
      build: () => PostsBloc(getPosts),
      act: (bloc) => bloc.add(const PostsEvent.started()),
      expect: () => const [PostsState.loading(), PostsState.empty()],
    );

    blocTest<PostsBloc, PostsState>(
      'started with no posts emits [loading, empty]',
      setUp: () =>
          when(() => getPosts(const NoParams()))
              .thenAnswer((_) async => right(const Cached.fresh(<Post>[]))),
      build: () => PostsBloc(getPosts),
      act: (bloc) => bloc.add(const PostsEvent.started()),
      expect: () => const [PostsState.loading(), PostsState.empty()],
    );

    blocTest<PostsBloc, PostsState>(
      'started failing emits [loading, error]',
      setUp: () => when(() => getPosts(const NoParams())).thenAnswer(
        (_) async => left(const PostsFailure.network(NetworkFailure.timeout())),
      ),
      build: () => PostsBloc(getPosts),
      act: (bloc) => bloc.add(const PostsEvent.started()),
      expect: () => const [
        PostsState.loading(),
        PostsState.error(PostsFailure.network(NetworkFailure.timeout())),
      ],
    );
  });

  group('PostsView', () {
    late _MockPostsBloc bloc;

    setUp(() => bloc = _MockPostsBloc());

    Future<void> pump(
      WidgetTester tester,
      PostsState state, {
      ThemeData? theme,
    }) {
      when(() => bloc.state).thenReturn(state);
      return tester.pumpApp(
        BlocProvider<PostsBloc>.value(value: bloc, child: const PostsView()),
        theme: theme,
      );
    }

    testWidgets('shows the posts', (tester) async {
      await pump(tester, _loaded([postOf(1, 'First'), postOf(2, 'Second')]));
      expect(find.text('First'), findsOneWidget);
      expect(find.text('Second'), findsOneWidget);
    });

    testWidgets('a saved copy is labelled as such, and can be retried', (
      tester,
    ) async {
      await pump(
        tester,
        PostsState.offline(
          NonEmptyList.fromList([postOf(1, 'Saved')]).getOrElse(() => fail('')),
          saved,
        ),
      );
      expect(find.text('Saved'), findsOneWidget);
      expect(
        find.text("You're offline. Showing posts saved on Mar 14, 2025."),
        findsOneWidget,
      );
      await tester.tap(find.text('Try again'));
      verify(() => bloc.add(const PostsEvent.started())).called(1);
    });

    testWidgets('live posts show no offline banner', (tester) async {
      await pump(tester, _loaded([postOf(1, 'Live')]));
      expect(find.textContaining('Showing posts saved'), findsNothing);
    });

    testWidgets('shows a labelled spinner while loading', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, const PostsState.loading());
      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('shows the empty message', (tester) async {
      await pump(tester, const PostsState.empty());
      expect(find.text('There are no posts yet.'), findsOneWidget);
    });

    testWidgets('shows a localized error and retries', (tester) async {
      await pump(
        tester,
        const PostsState.error(
          PostsFailure.network(NetworkFailure.noConnection()),
        ),
      );
      expect(find.textContaining("You're offline"), findsOneWidget);
      await tester.tap(find.text('Try again'));
      verify(() => bloc.add(const PostsEvent.started())).called(1);
    });

    for (final (name, theme) in [
      ('light', AppTheme.light()),
      ('dark', AppTheme.dark()),
    ]) {
      testWidgets('meets accessibility guidelines ($name)', (tester) async {
        final semantics = tester.ensureSemantics();
        await pump(
          tester,
          PostsState.offline(
            NonEmptyList.fromList([postOf(1, 'First')])
                .getOrElse(() => fail('')),
            saved,
          ),
          theme: theme,
        );
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  });

  testWidgets('PostsPage creates its bloc from DI and loads', (tester) async {
    final getPosts = _MockGetPosts();
    when(() => getPosts(const NoParams()))
        .thenAnswer((_) async => right(const Cached.fresh(<Post>[])));
    getIt.registerFactory<PostsBloc>(() => PostsBloc(getPosts));
    addTearDown(getIt.reset);

    await tester.pumpApp(const PostsPage());
    await tester.pump();

    expect(find.text('There are no posts yet.'), findsOneWidget);
  });
}
