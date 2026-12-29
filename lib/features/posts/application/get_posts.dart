import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/domain/failures/posts_failure.dart';
import 'package:template/features/posts/domain/repositories/i_posts_repository.dart';

/// Loads the latest posts, falling back to the last saved copy offline.
@injectable
class GetPosts implements UseCase<PostsFailure, Cached<List<Post>>, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IPostsRepository _repository;

  @override
  Future<Either<PostsFailure, Cached<List<Post>>>> call(NoParams params) =>
      _repository.getPosts();
}
