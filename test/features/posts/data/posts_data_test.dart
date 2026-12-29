import 'dart:convert';
import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/posts/data/datasources/posts_api.dart';
import 'package:template/features/posts/data/datasources/posts_remote_data_source.dart';
import 'package:template/features/posts/data/datasources/posts_remote_data_source_impl.dart';
import 'package:template/features/posts/data/models/post_dto.dart';
import 'package:template/features/posts/data/posts_data_module.dart';
import 'package:template/features/posts/data/repositories/posts_repository_impl.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/domain/failures/posts_failure.dart';

import '../helpers.dart';

class _MockRemote extends Mock implements PostsRemoteDataSource;

class _MockApi extends Mock implements PostsApi;

class _MockLogger extends Mock implements AppLogger;

class _Module extends PostsDataModule;

/// Answers every request with [body] and remembers it.
final class _Adapter implements HttpClientAdapter {
  new(this.body);

  final String body;
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      body,
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('PostsApi (real Retrofit client, fake HTTP)', () {
    test('GETs /posts with the limit and decodes the list', () async {
      final adapter = _Adapter(
        jsonEncode([
          {'id': 1, 'title': 'one', 'body': 'x'},
          {'id': 2, 'title': 'two'},
        ]),
      );
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'))
        ..httpClientAdapter = adapter;

      final posts = await PostsApi(dio).getPosts(5);

      expect(posts.map((p) => p.title), ['one', 'two']);
      expect(
        adapter.last!.uri.toString(),
        'https://api.example.com/posts?_limit=5',
      );
      expect(adapter.last!.method, 'GET');
    });

    test('the module builds the client on the shared Dio', () {
      expect(_Module().postsApi(Dio()), isA<PostsApi>());
    });
  });

  test('the remote data source asks for one page', () async {
    final api = _MockApi();
    when(() => api.getPosts(PostsRemoteDataSourceImpl.pageSize))
        .thenAnswer((_) async => const [PostDto(id: 1, title: 'a')]);
    expect(await PostsRemoteDataSourceImpl(api).getPosts(), const [
      PostDto(id: 1, title: 'a'),
    ]);
  });

  group('PostsRepositoryImpl', () {
    late _MockRemote remote;
    late FakeStorage storage;
    late PostsRepositoryImpl repository;

    setUp(() {
      remote = _MockRemote();
      storage = FakeStorage();
      repository = PostsRepositoryImpl(
        remote,
        StorageOfflineCache(storage),
        OfflinePolicy.standard,
        _MockLogger(),
        const SystemClock(),
      );
    });

    /// The posts of a successful result, whether fresh or saved.
    List<Post>? valueOf(Either<PostsFailure, Cached<List<Post>>> result) =>
        result.toNullable()?.map(fresh: (c) => c.value, stale: (c) => c.value);

    test('maps valid DTOs to fresh posts, in order', () async {
      when(() => remote.getPosts()).thenAnswer(
        (_) async => const [
          PostDto(id: 2, title: 'b'),
          PostDto(id: 1, title: 'a'),
        ],
      );
      final result = await repository.getPosts();
      // Lists compare by identity inside Either, so compare the contents.
      expect(result.getRight().toNullable(), isA<CachedFresh<List<Post>>>());
      expect(valueOf(result), [postOf(2, 'b'), postOf(1, 'a')]);
    });

    test('an empty response is an empty list', () async {
      when(() => remote.getPosts()).thenAnswer((_) async => const []);
      final result = await repository.getPosts();
      expect(result.isRight(), isTrue);
      expect(valueOf(result), isEmpty);
    });

    test('one invalid post makes the whole response a bad response', () async {
      when(() => remote.getPosts()).thenAnswer(
        (_) async => const [
          PostDto(id: 1, title: 'a'),
          PostDto(id: 0, title: 'bad'),
        ],
      );
      expect(
        await repository.getPosts(),
        left<PostsFailure, Cached<List<Post>>>(
          const PostsFailure.network(NetworkFailure.badResponse()),
        ),
      );
    });

    group('when the network fails', () {
      void failWith(DioExceptionType type, {int? status}) {
        when(() => remote.getPosts()).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/posts'),
            type: type,
            response: status == null
                ? null
                : Response<dynamic>(
                    requestOptions: RequestOptions(path: '/posts'),
                    statusCode: status,
                  ),
          ),
        );
      }

      Future<void> saveACopy() async {
        when(() => remote.getPosts())
            .thenAnswer((_) async => const [PostDto(id: 7, title: 'saved')]);
        await repository.getPosts();
      }

      test('with nothing saved it is a typed network failure', () async {
        failWith(DioExceptionType.connectionError);
        expect(
          await repository.getPosts(),
          left<PostsFailure, Cached<List<Post>>>(
            const PostsFailure.network(NetworkFailure.noConnection()),
          ),
        );
      });

      test('the last good copy is returned, marked as saved', () async {
        await saveACopy();
        failWith(DioExceptionType.connectionError);
        final result = (await repository.getPosts()).toNullable();
        expect(result, isA<CachedStale<List<Post>>>());
        expect((result! as CachedStale<List<Post>>).value, [
          postOf(7, 'saved'),
        ]);
      });

      test('timeouts and server errors also fall back', () async {
        await saveACopy();
        failWith(DioExceptionType.receiveTimeout);
        expect((await repository.getPosts()).isRight(), isTrue);
        failWith(DioExceptionType.badResponse, status: 503);
        expect((await repository.getPosts()).isRight(), isTrue);
      });

      test('an expired session is never hidden by old data', () async {
        await saveACopy();
        failWith(DioExceptionType.badResponse, status: 401);
        expect(
          await repository.getPosts(),
          left<PostsFailure, Cached<List<Post>>>(
            const PostsFailure.network(NetworkFailure.unauthorized()),
          ),
        );
      });

      test('a corrupt saved copy is ignored', () async {
        storage.data[PostsRepositoryImpl.cacheKey.value] =
            '{"payload": "not a list", "at": "2025-01-01T00:00:00Z"}';
        failWith(DioExceptionType.connectionError);
        expect((await repository.getPosts()).isLeft(), isTrue);
      });

      test('a saved copy holding an invalid post is ignored', () async {
        storage.data[PostsRepositoryImpl.cacheKey.value] = jsonEncode({
          'payload': jsonEncode([
            {'id': 0, 'title': 'bad'},
          ]),
          'at': DateTime.now().toIso8601String(),
        });
        failWith(DioExceptionType.connectionError);
        expect((await repository.getPosts()).isLeft(), isTrue);
      });
    });
  });

  test('a DTO can be made from a valid post and back', () {
    final post = postOf(3, 'round trip');
    expect(PostDto.fromDomain(post).toDomain(), Some(post));
  });
}
