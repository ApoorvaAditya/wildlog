import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/data/models/park_model.dart';
import 'package:wildlog/features/parks/data/models/park_progress_model.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/domain/value_objects/us_region.dart';

import '../helpers.dart';

Map<String, dynamic> _parkJson({
  String id = 'zion',
  String name = 'Zion',
  List<String> states = const ['UT'],
  double lat = 37.3,
  List<int> bestMonths = const [4, 10],
}) => {
  'id': id,
  'name': name,
  'npsCode': 'zion',
  'states': states,
  'location': {'lat': lat, 'lng': -113.05},
  'established': 1919,
  'bestMonths': bestMonths,
};

void main() {
  group('ParkModel', () {
    test('decodes a valid park', () {
      expect(
        ParkModel.fromJson(_parkJson()).toDomain(Country.unitedStates),
        Some(parkOf()),
      );
    });

    test('rejects a park with any invalid field', () {
      for (final json in [
        _parkJson(id: 'Zion'),
        _parkJson(name: ' '),
        _parkJson(states: const []),
        _parkJson(states: const ['XX']),
        _parkJson(lat: 100),
        _parkJson(bestMonths: const [13]),
        {..._parkJson(), 'npsCode': 'ZION'},
        {..._parkJson(), 'established': 1700},
      ]) {
        expect(
          ParkModel.fromJson(json).toDomain(Country.unitedStates),
          const None(),
          reason: '$json',
        );
      }
    });

    test('keeps every region and month', () {
      final park = ParkModel.fromJson(
        _parkJson(states: const ['WY', 'MT', 'ID'], bestMonths: const [9, 5]),
      ).toDomain(Country.unitedStates).getOrElse(() => fail('invalid'));
      expect(park.regions.items, [
        UsRegion.wyoming,
        UsRegion.montana,
        UsRegion.idaho,
      ]);
      expect(park.bestMonths, {Month.may, Month.september});
    });
  });

  group('ParkCatalogModel', () {
    ParkCatalogModel catalog(
      List<Map<String, dynamic>> parks, {
      String country = 'US',
      int schemaVersion = 1,
    }) => ParkCatalogModel.fromJson({
      'schemaVersion': schemaVersion,
      'country': country,
      'parks': parks,
    });

    test('keeps the valid parks, sorted by name', () {
      final model = catalog([
        _parkJson(),
        _parkJson(id: 'acadia', name: 'Acadia', states: const ['ME']),
        _parkJson(id: 'bad', name: ''),
      ]);
      final domain = model.toDomain().getOrElse(() => fail('invalid'));
      expect(domain.country, Country.unitedStates);
      expect(domain.parks.items.map((p) => p.name.value), ['Acadia', 'Zion']);
      expect(model.invalidParkIds, ['bad']);
    });

    test('is invalid with no valid park', () {
      final model = catalog([_parkJson(id: 'bad', name: '')]);
      expect(model.toDomain(), const None());
    });

    test('is invalid for an unknown country, with every park invalid', () {
      final model = catalog([_parkJson()], country: 'XX');
      expect(model.toDomain(), const None());
      expect(model.invalidParkIds, ['zion']);
    });

    test('refuses a newer file format', () {
      expect(catalog([_parkJson()], schemaVersion: 2).toDomain(), const None());
    });
  });

  group('ParkProgressModel', () {
    test('round-trips through JSON', () {
      final progress = progressOf({
        'zion': ParkStatus.completed,
        'yosemite': ParkStatus.notVisited,
      });
      final json = ParkProgressModel.fromDomain(progress).toJson();
      final decoded = ParkProgressModel.fromJson(json);
      expect(decoded.toDomain(), progress);
      expect(decoded.hasInvalidEntries, isFalse);
    });

    test('stores wire names and UTC times', () {
      final json = ParkProgressModel.fromDomain(
        progressOf({'zion': ParkStatus.needToGoBack}),
      ).toJson();
      expect(json['entries'], {
        'zion': {
          'status': 'need_to_go_back',
          'updatedAt': '2026-12-29T12:00:00.000Z',
        },
      });
    });

    test('leaves out invalid entries', () {
      final model = ParkProgressModel.fromJson({
        'entries': {
          'zion': {'status': 'completed', 'updatedAt': '2026-12-29T12:00:00Z'},
          'Bad Id': {
            'status': 'completed',
            'updatedAt': '2026-12-29T12:00:00Z',
          },
          'acadia': {'status': 'gone', 'updatedAt': '2026-12-29T12:00:00Z'},
        },
      });
      expect(
        model.toDomain(),
        ParkProgress.empty.withStatus(
          parkIdOf('zion'),
          ParkStatus.completed,
          testNow,
        ),
      );
      expect(model.hasInvalidEntries, isTrue);
    });
  });
}
