import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:test/test.dart';

void main() {
  test('create accepts a lowercase v4 UUID and nothing else', () {
    const good = '123e4567-e89b-42d3-a456-426614174000';
    expect(UniqueId.create(good).isRight(), isTrue);
    for (final bad in [
      '',
      'nope',
      '123E4567-E89B-42D3-A456-426614174000', // uppercase
      '123e4567-e89b-12d3-a456-426614174000', // not version 4
      '123e4567-e89b-42d3-c456-426614174000', // wrong variant
      '123e4567e89b42d3a456426614174000', // no hyphens
    ]) {
      expect(UniqueId.create(bad).isLeft(), isTrue, reason: bad);
    }
    expect(UniqueId.create(good), UniqueId.create(good));
  });

  test('generated ids are always valid and differ', () {
    final generator = RandomIdGenerator(SecureRandomSource());
    final ids = {for (var i = 0; i < 100; i++) generator.next()};
    expect(ids, hasLength(100));
    for (final id in ids) {
      expect(UniqueId.create(id.value).isRight(), isTrue);
    }
  });

  test('fromBytes pads, cuts, and forces the version and variant', () {
    final id = UniqueId.fromBytes(List.filled(40, 0xff));
    expect(UniqueId.create(id.value).isRight(), isTrue);
    expect(
      UniqueId.fromBytes(const []).value,
      '00000000-0000-4000-8000-000000000000',
    );
  });

  test('SequentialIdGenerator counts up', () {
    final generator = SequentialIdGenerator();
    expect(generator.next().value, '00000000-0000-4000-8000-000000000001');
    expect(generator.next().value, '00000000-0000-4000-8000-000000000002');
  });
}
