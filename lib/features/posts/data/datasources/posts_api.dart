import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:template/features/posts/data/models/post_dto.dart';

part 'posts_api.g.dart';

/// Retrofit client for the posts endpoint (generated: `posts_api.g.dart`).
///
/// Only `PostsRemoteDataSourceImpl` uses it, behind the data-source
/// interface; features never touch Retrofit or Dio directly.
@RestApi()
abstract class PostsApi {
  /// Creates the client on top of the app's configured [dio]
  /// (the base URL comes from `AppConfig`).
  factory(Dio dio) = _PostsApi;

  /// `GET /posts?_limit=<limit>`.
  @GET('/posts')
  Future<List<PostDto>> getPosts(@Query('_limit') int limit);
}
