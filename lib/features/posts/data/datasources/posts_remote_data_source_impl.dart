import 'package:injectable/injectable.dart';
import 'package:template/features/posts/data/datasources/posts_api.dart';
import 'package:template/features/posts/data/datasources/posts_remote_data_source.dart';
import 'package:template/features/posts/data/models/post_dto.dart';

/// [PostsRemoteDataSource] backed by the Retrofit [PostsApi].
@LazySingleton(as: PostsRemoteDataSource)
final class PostsRemoteDataSourceImpl implements PostsRemoteDataSource {
  /// Creates the data source on top of [_api].
  const new(this._api);

  /// How many posts one request asks for.
  static const int pageSize = 20;

  final PostsApi _api;

  @override
  Future<List<PostDto>> getPosts() => _api.getPosts(pageSize);
}
