import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:template/features/posts/data/models/post_dto.dart';
import 'package:template/features/posts/domain/value_objects/post_id.dart';
import 'package:template/features/posts/domain/value_objects/post_title.dart';

import '../helpers.dart';

void main() {
  group('PostId', () {
    test('accepts positive ids only', () {
      expect(PostId.create(1).isRight(), isTrue);
      expect(
        PostId.create(0),
        left<ValueFailure<int>, PostId>(
          const ValueFailure.belowMinimum(failedValue: 0, min: 1),
        ),
      );
      expect(PostId.create(-5).isLeft(), isTrue);
    });

    test('has value equality', () {
      expect(PostId.create(7), PostId.create(7));
      expect(PostId.create(7).toString(), contains('7'));
      expect(
        PostId.create(7).map((i) => i.hashCode),
        PostId.create(7).map((i) => i.hashCode),
      );
    });
  });

  group('PostTitle', () {
    test('trims and validates', () {
      expect(PostTitle.create('  Hi  ').map((t) => t.value).toNullable(), 'Hi');
      for (final bad in ['', '   ']) {
        expect(PostTitle.create(bad).isLeft(), isTrue, reason: '"$bad"');
      }
      expect(
        PostTitle.create('x' * (PostTitle.maxLength + 1)).isLeft(),
        isTrue,
      );
      expect(PostTitle.create('x' * PostTitle.maxLength).isRight(), isTrue);
    });

    test('has value equality', () {
      expect(PostTitle.create('a'), PostTitle.create(' a '));
      expect(PostTitle.create('a').toString(), contains('a'));
      expect(
        PostTitle.create('a').map((t) => t.hashCode),
        PostTitle.create('a').map((t) => t.hashCode),
      );
    });
  });

  group('PostDto', () {
    test('decodes and ignores unknown fields', () {
      final dto = PostDto.fromJson(const {
        'userId': 1,
        'id': 3,
        'title': ' T ',
        'body': 'ignored',
      });
      expect(dto.toDomain(), Some(postOf(3, 'T')));
    });

    test('invalid id or title gives None', () {
      expect(const PostDto(id: 0, title: 'T').toDomain(), const None());
      expect(const PostDto(id: 1, title: ' ').toDomain(), const None());
    });

    test('wrong JSON types throw (guardNetwork maps them)', () {
      expect(
        () => PostDto.fromJson(const {'id': 'x', 'title': 'T'}),
        throwsA(isA<TypeError>()),
      );
    });
  });
}
