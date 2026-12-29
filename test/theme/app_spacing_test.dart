import 'package:flutter_test/flutter_test.dart';
import 'package:template/theme/app_spacing.dart';

void main() {
  const a = AppSpacing.regular;
  const b = AppSpacing(xs: 8, sm: 16, md: 32, lg: 48, xl: 64);

  test('copyWith replaces only the given values', () {
    final copy = a.copyWith(md: 20);
    expect(copy.md, 20);
    expect([copy.xs, copy.sm, copy.lg, copy.xl], [a.xs, a.sm, a.lg, a.xl]);
    expect(a.copyWith().md, a.md);
  });

  test('lerp interpolates every value and tolerates null', () {
    final mid = a.lerp(b, 0.5);
    expect([mid.xs, mid.sm, mid.md, mid.lg, mid.xl], [6, 12, 24, 36, 48]);
    expect(a.lerp(null, 0.5), same(a));
  });

  test('overshooting curves are clamped, never negative or reversed', () {
    final under = a.lerp(b, -2);
    expect([under.xs, under.xl], [a.xs, a.xl]);
    final over = a.lerp(b, 3);
    expect([over.xs, over.xl], [b.xs, b.xl]);
  });

  test('a negative, NaN or shrinking scale cannot be built', () {
    AppSpacing build(double xs, double sm) =>
        AppSpacing(xs: xs, sm: sm, md: 16, lg: 24, xl: 32);
    expect(() => build(-1, 8), throwsA(isA<AssertionError>()));
    expect(() => build(double.nan, 8), throwsA(isA<AssertionError>()));
    expect(() => build(8, 4), throwsA(isA<AssertionError>()));
  });
}
