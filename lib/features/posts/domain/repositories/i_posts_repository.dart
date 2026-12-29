import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/domain/failures/posts_failure.dart';

/// Read access to posts. Never throws.
abstract interface class IPostsRepository {
  /// The latest posts (possibly empty): fresh from the server, or the last
  /// saved copy when the server cannot be reached.
  @useResult
  Future<Either<PostsFailure, Cached<List<Post>>>> getPosts();
}
