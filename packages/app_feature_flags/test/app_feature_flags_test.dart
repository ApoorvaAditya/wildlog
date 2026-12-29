import 'package:app_feature_flags/app_feature_flags.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:test/test.dart';

enum _Flag implements FeatureFlag {
  off,
  on;

  @override
  String get key => switch (this) {
    off => 'off_flag',
    on => 'on_flag',
  };

  @override
  bool get defaultValue => switch (this) {
    off => false,
    on => true,
  };
}

void main() {
  test('with no overrides every flag is at its default', () {
    const flags = StaticFeatureFlags();
    expect(flags.isEnabled(_Flag.off), isFalse);
    expect(flags.isEnabled(_Flag.on), isTrue);
  });

  test('overrides win, by key', () {
    const flags = StaticFeatureFlags({'off_flag': true, 'on_flag': false});
    expect(flags.isEnabled(_Flag.off), isTrue);
    expect(flags.isEnabled(_Flag.on), isFalse);
  });

  test('opt-in registers the default flags', () async {
    final getIt = GetIt.asNewInstance();
    initFeatureFlagsPackage();
    await AppFeatureFlagsPackageModule().init(GetItHelper(getIt));
    final flags = getIt<FeatureFlags>();
    expect(flags, isA<StaticFeatureFlags>());
    expect(flags.isEnabled(_Flag.off), isFalse);
    expect(flags.isEnabled(_Flag.on), isTrue);
  });
}
