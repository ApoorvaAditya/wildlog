part of 'posts_bloc.dart';

/// Inputs to [PostsBloc].
@freezed
sealed class PostsEvent with _$PostsEvent {
  /// Load (or reload) the posts.
  const factory started() = PostsStarted;
}
