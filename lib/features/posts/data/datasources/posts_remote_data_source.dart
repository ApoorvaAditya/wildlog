import 'package:template/features/posts/data/models/post_dto.dart';

/// Remote source of posts. Implementations may throw; the repository maps
/// everything to a failure.
abstract interface class PostsRemoteDataSource {
  /// The latest posts as the API sends them.
  Future<List<PostDto>> getPosts();
}
