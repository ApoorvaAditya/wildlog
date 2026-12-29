import 'package:flutter_test/flutter_test.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/domain/value_objects/post_id.dart';
import 'package:template/features/posts/domain/value_objects/post_title.dart';

/// A valid [Post]; fails the test if the values are invalid.
Post postOf(int id, String title) => Post(
  id: PostId.create(id).getOrElse((f) => fail('$f')),
  title: PostTitle.create(title).getOrElse((f) => fail('$f')),
);
