import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/posts/data/datasources/posts_remote_data_source.dart';
import 'package:template/features/posts/data/models/post_dto.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/domain/failures/posts_failure.dart';
import 'package:template/features/posts/domain/repositories/i_posts_repository.dart';
import 'package:template/infrastructure/network/guard_network.dart';

/// [IPostsRepository] backed by a [PostsRemoteDataSource], with the last
/// good response saved for when the network is not available.
///
/// Exception boundary: `guardNetwork` maps every transport and decoding error
/// to a `NetworkFailure`. A response containing any invalid post is a bad
/// response as a whole, never a partially wrong list. When the fetch fails
/// for a temporary reason, the saved copy (if not too old) is returned as
/// `Cached.stale`; an expired session or a rejected request is still an
/// error.
@LazySingleton(as: IPostsRepository)
final class PostsRepositoryImpl implements IPostsRepository {
  /// Creates the repository.
  const new(this._remote, this._cache, this._policy, this._logger, this._clock);

  /// Where the saved copy lives.
  static final CacheKey cacheKey = CacheKey.create('posts.latest')
      .getOrElse((f) => throw StateError('invalid cache key: $f'));

  final PostsRemoteDataSource _remote;
  final OfflineCache _cache;
  final OfflinePolicy _policy;
  final AppLogger _logger;
  final Clock _clock;

  @override
  Future<Either<PostsFailure, Cached<List<Post>>>> getPosts() =>
      fetchWithFallback<PostsFailure, List<Post>>(
        cache: _cache,
        logger: _logger,
        clock: _clock,
        key: cacheKey,
        policy: _policy,
        fetch: _fetch,
        encode: (posts) =>
            jsonEncode([for (final p in posts) PostDto.fromDomain(p).toJson()]),
        decode: _decode,
        fallbackWhen: (failure) => switch (failure) {
          PostsNetworkFailure(:final failure) => failure.allowsOfflineFallback,
        },
      );

  Future<Either<PostsFailure, List<Post>>> _fetch() async =>
      (await guardNetwork(_remote.getPosts))
          .mapLeft(PostsFailure.network)
          .flatMap(
            (dtos) =>
                Option.sequenceList(
                  dtos.map((dto) => dto.toDomain()).toList(),
                ).toEither(
                  () =>
                      const PostsFailure.network(NetworkFailure.badResponse()),
                ),
          );

  /// `None` when the saved text is not a valid list of posts.
  static Option<List<Post>> _decode(String payload) =>
      decodeJsonList(payload).flatMap(
        (items) => Option.sequenceList([
          for (final item in items)
            switch (item) {
              final Map<String, dynamic> json => Option.tryCatch(
                () => PostDto.fromJson(json),
              ).flatMap((dto) => dto.toDomain()),
              _ => const None(),
            },
        ]),
      );
}
