import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/posts/application/get_posts.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/domain/failures/posts_failure.dart';
import 'package:template/features/posts/domain/repositories/i_posts_repository.dart';

import '../helpers.dart';

class _MockRepository extends Mock implements IPostsRepository;

void main() {
  test('returns the repository result', () async {
    final repository = _MockRepository();
    final posts = Cached.fresh([postOf(1, 'a')]);
    when(repository.getPosts).thenAnswer((_) async => right(posts));
    expect(
      await GetPosts(repository)(const NoParams()),
      right<PostsFailure, Cached<List<Post>>>(posts),
    );
  });
}
