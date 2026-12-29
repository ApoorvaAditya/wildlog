import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/features/posts/domain/value_objects/post_id.dart';
import 'package:template/features/posts/domain/value_objects/post_title.dart';

part 'post.freezed.dart';

/// A post. Holds only validated values, so it is always valid.
@freezed
abstract class Post with _$Post {
  /// Creates a post from already-validated parts.
  const factory({required PostId id, required PostTitle title}) = _Post;
}
