import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/posts/application/get_posts.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/domain/failures/posts_failure.dart';

part 'posts_bloc.freezed.dart';
part 'posts_event.dart';
part 'posts_state.dart';

/// Loads posts. `started` also reloads after an error.
@injectable
class PostsBloc extends Bloc<PostsEvent, PostsState> {
  /// Creates the bloc. Dispatch [PostsEvent.started] to load.
  new(this._getPosts) : super(const PostsState.initial()) {
    on<PostsEvent>(_onEvent, transformer: droppable());
  }

  final GetPosts _getPosts;

  Future<void> _onEvent(PostsEvent event, Emitter<PostsState> emit) =>
      switch (event) {
        PostsStarted() => _onStarted(emit),
      };

  Future<void> _onStarted(Emitter<PostsState> emit) async {
    emit(const PostsState.loading());
    final result = await _getPosts(const NoParams());
    emit(
      result.match(
        PostsState.error,
        (cached) => switch (cached) {
          CachedFresh(:final value) => NonEmptyList.fromList(
            value,
          ).match(() => const PostsState.empty(), PostsState.loaded),
          CachedStale(:final value, :final cachedAt) =>
            NonEmptyList.fromList(value).match(
              () => const PostsState.empty(),
              (posts) => PostsState.offline(posts, cachedAt),
            ),
        },
      ),
    );
  }
}
