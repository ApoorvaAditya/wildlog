import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/domain/value_objects/post_id.dart';
import 'package:template/features/posts/domain/value_objects/post_title.dart';

part 'post_dto.freezed.dart';
part 'post_dto.g.dart';

/// A post as the API sends it. Raw and unvalidated; unknown fields are
/// ignored.
@freezed
abstract class PostDto with _$PostDto {
  /// Creates a DTO from raw fields.
  const factory({required int id, required String title}) = _PostDto;

  const new _();

  /// Decodes a DTO from JSON. Throws if `id` or `title` are missing or have
  /// the wrong type; callers run inside `guardNetwork`.
  factory fromJson(Map<String, dynamic> json) => _$PostDtoFromJson(json);

  /// The DTO for a valid post (used to save it for offline use).
  factory fromDomain(Post post) =>
      PostDto(id: post.id.value, title: post.title.value);

  /// Validates the raw data. `None` when the id or title is invalid.
  Option<Post> toDomain() => PostId.create(id).toOption().flatMap(
    (id) =>
        PostTitle.create(title)
            .toOption()
            .map((title) => Post(id: id, title: title)),
  );
}
