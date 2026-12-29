part of 'posts_bloc.dart';

/// Every state the posts screen can be in. `loaded` always has at least one
/// post; an empty result is its own state.
@freezed
sealed class PostsState with _$PostsState {
  /// Nothing requested yet.
  const factory initial() = PostsInitial;

  /// Loading.
  const factory loading() = PostsLoading;

  /// Loaded, and there are no posts.
  const factory empty() = PostsEmpty;

  /// At least one post, fetched just now.
  const factory loaded(NonEmptyList<Post> posts) = PostsLoaded;

  /// At least one post, from the copy saved at [savedAt] because the server
  /// could not be reached. Dispatch [PostsEvent.started] to try again.
  const factory offline(NonEmptyList<Post> posts, DateTime savedAt) =
      PostsOffline;

  /// Loading failed; dispatch [PostsEvent.started] to retry.
  const factory error(PostsFailure failure) = PostsError;
}
