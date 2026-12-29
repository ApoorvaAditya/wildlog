import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:template/features/settings/data/datasources/settings_local_data_source_impl.dart';
import 'package:template/features/settings/data/models/settings_model.dart';
import 'package:template/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';

import '../helpers.dart';

class _MockDataSource extends Mock implements SettingsLocalDataSource;

class _MockStorage extends Mock implements KeyValueStorage;

class _MockLogger extends Mock implements AppLogger;

void main() {
  group('SettingsLocalDataSourceImpl', () {
    late _MockStorage storage;
    late SettingsLocalDataSourceImpl dataSource;

    setUp(() {
      storage = _MockStorage();
      dataSource = SettingsLocalDataSourceImpl(storage);
    });

    test('reads and decodes the settings document', () async {
      when(() => storage.read(SettingsLocalDataSourceImpl.key)).thenAnswer(
        (_) async => right(const Some('{"theme":"dark","languageCode":"es"}')),
      );
      expect(
        await dataSource.getSettings(),
        right<StorageFailure, Option<SettingsModel>>(
          const Some(SettingsModel(theme: 'dark', languageCode: 'es')),
        ),
      );
    });

    test('nothing stored is None', () async {
      when(() => storage.read(any()))
          .thenAnswer((_) async => right(const None()));
      expect(
        await dataSource.getSettings(),
        right<StorageFailure, Option<SettingsModel>>(const None()),
      );
    });

    test('an unreadable document is corrupted', () async {
      for (final raw in ['nope', '[]', '{"theme":1}', '{}']) {
        when(() => storage.read(any()))
            .thenAnswer((_) async => right(Some(raw)));
        expect(
          await dataSource.getSettings(),
          left<StorageFailure, Option<SettingsModel>>(
            const StorageFailure.corrupted(),
          ),
          reason: raw,
        );
      }
    });

    test('a storage failure is passed on', () async {
      when(() => storage.read(any()))
          .thenAnswer((_) async => left(const StorageFailure.unavailable()));
      expect(
        await dataSource.getSettings(),
        left<StorageFailure, Option<SettingsModel>>(
          const StorageFailure.unavailable(),
        ),
      );
    });

    test('writes the settings document as JSON', () async {
      when(() => storage.write(any(), any()))
          .thenAnswer((_) async => right(unit));
      await dataSource.saveSettings(const SettingsModel(theme: 'light'));
      verify(
        () => storage.write(
          SettingsLocalDataSourceImpl.key,
          '{"theme":"light","languageCode":null}',
        ),
      ).called(1);
    });
  });

  group('SettingsRepositoryImpl', () {
    late _MockDataSource dataSource;
    late SettingsRepositoryImpl repository;

    setUpAll(() => registerFallbackValue(const SettingsModel(theme: '')));

    setUp(() {
      dataSource = _MockDataSource();
      repository = SettingsRepositoryImpl(dataSource, _MockLogger());
    });

    test('returns defaults when nothing is stored', () async {
      when(() => dataSource.getSettings())
          .thenAnswer((_) async => right(const None()));
      expect(
        await repository.getSettings(),
        right<SettingsFailure, AppSettings>(AppSettings.defaults),
      );
    });

    test('returns stored settings', () async {
      when(() => dataSource.getSettings()).thenAnswer(
        (_) async =>
            right(const Some(SettingsModel(theme: 'dark', languageCode: 'es'))),
      );
      expect(
        await repository.getSettings(),
        right<SettingsFailure, AppSettings>(
          AppSettings(theme: ThemePreference.dark, locale: languageOf('es')),
        ),
      );
    });

    test('invalid data is corruptedData', () async {
      when(() => dataSource.getSettings()).thenAnswer(
        (_) async => right(const Some(SettingsModel(theme: 'neon'))),
      );
      expect(
        await repository.getSettings(),
        left<SettingsFailure, AppSettings>(
          const SettingsFailure.corruptedData(),
        ),
      );
    });

    test('storage failures are mapped', () async {
      when(() => dataSource.getSettings())
          .thenAnswer((_) async => left(const StorageFailure.corrupted()));
      expect(
        await repository.getSettings(),
        left<SettingsFailure, AppSettings>(
          const SettingsFailure.corruptedData(),
        ),
      );

      when(() => dataSource.getSettings())
          .thenAnswer((_) async => left(const StorageFailure.unavailable()));
      expect(
        await repository.getSettings(),
        left<SettingsFailure, AppSettings>(const SettingsFailure.storage()),
      );

      when(() => dataSource.saveSettings(any()))
          .thenAnswer((_) async => left(const StorageFailure.unavailable()));
      expect(
        await repository.saveSettings(AppSettings.defaults),
        left<SettingsFailure, Unit>(const SettingsFailure.storage()),
      );
    });

    test('saving passes the data source result on', () async {
      when(() => dataSource.saveSettings(any()))
          .thenAnswer((_) async => right(unit));
      expect(
        await repository.saveSettings(AppSettings.defaults),
        right<SettingsFailure, Unit>(unit),
      );
    });
  });
}
