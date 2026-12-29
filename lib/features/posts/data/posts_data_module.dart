import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/posts/data/datasources/posts_api.dart';

/// Provides the Retrofit client for posts on the app's single `Dio`.
@module
abstract class PostsDataModule {
  /// The posts API client.
  @lazySingleton
  PostsApi postsApi(Dio dio) => PostsApi(dio);
}
