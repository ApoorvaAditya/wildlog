import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/data/models/country_index_model.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/data/models/park_model.dart';
import 'package:wildlog/features/parks/data/models/park_progress_model.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_designation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

import '../helpers.dart';

Map<String, dynamic> _parkJson({
  String id = 'zion',
  String name = 'Zion',
  List<String> regions = const ['US-UT'],
  Map<String, String> sources = const {'nps': 'zion'},
  double lat = 37.3,
  List<int> bestMonths = const [4, 10],
}) => {
  'id': id,
  'name': name,
  'sources': sources,
  'regions': regions,
  'location': {'lat': lat, 'lng': -113.05},
  'established': 1919,
  'bestMonths': bestMonths,
};

/// The park of [_parkJson] with [extra] added, read back.
Option<Park> _parkWith(Map<String, dynamic> extra) =>
    ParkModel.fromJson({..._parkJson(), ...extra}).toDomain(unitedStates);

void main() {
  group('description and photo', () {
    test('are none when left out', () {
      final park = _parkWith(const {}).toNullable()!;
      expect(park.description, const None());
      expect(park.photo, const None());
    });

    test('are read and trimmed', () {
      final park = _parkWith(const {
        'description': ' Red cliffs. ',
        'photo': {'credit': ' NPS ', 'alt': ' Cliffs '},
      }).toNullable()!;
      expect(park.description.map((d) => d.value), const Some('Red cliffs.'));
      expect(
        park.photo.map((p) => (p.credit, p.alt)),
        const Some(('NPS', 'Cliffs')),
      );
    });

    test('make the park invalid when written wrong', () {
      for (final extra in [
        {'description': '  '},
        {'description': 'a' * 2001},
        {
          'photo': {'credit': '', 'alt': 'Cliffs'},
        },
        {
          'photo': {'credit': 'NPS', 'alt': 'a' * 501},
        },
      ]) {
        expect(_parkWith(extra), const None(), reason: '$extra');
      }
    });
  });

  group('designation', () {
    ParkModel model([String? designation]) => ParkModel.fromJson({
      'id': 'zion',
      'name': 'Zion',
      'regions': ['US-UT'],
      'sources': {'nps': 'zion'},
      'location': {'lat': 37.3, 'lng': -113.05},
      'established': 1919,
      'bestMonths': [4],
      'designation': ?designation,
    });

    test('a park that names none is a National Park', () {
      expect(
        model().toDomain(unitedStates).map((p) => p.designation),
        const Some(ParkDesignation.nationalPark),
      );
    });

    test('every designation is read by its wire name', () {
      for (final designation in ParkDesignation.values) {
        expect(
          model(designation.wireName)
              .toDomain(unitedStates)
              .map((p) => p.designation),
          Some(designation),
        );
      }
    });

    test('an unknown designation makes the park invalid', () {
      expect(model('stateForest').toDomain(unitedStates), const None());
    });
  });

  group('ParkModel', () {
    test('decodes a valid park', () {
      final park = ParkModel.fromJson(_parkJson()).toDomain(unitedStates);
      expect(park, Some(parkOf()));
      expect(
        park.flatMap((p) => p.sourceId('nps')).map((s) => s.id),
        const Some('zion'),
      );
      expect(park.flatMap((p) => p.sourceId('pc')), const None());
    });

    test('rejects a park with any invalid field', () {
      for (final json in [
        _parkJson(id: 'Zion'),
        _parkJson(name: ' '),
        _parkJson(regions: const []),
        _parkJson(regions: const ['UT']),
        _parkJson(regions: const ['CA-AB']),
        _parkJson(lat: 100),
        _parkJson(bestMonths: const [13]),
        _parkJson(sources: const {'nps': ''}),
        {..._parkJson(), 'established': 1700},
      ]) {
        expect(
          ParkModel.fromJson(json).toDomain(unitedStates),
          const None(),
          reason: '$json',
        );
      }
    });

    test('keeps every region and month', () {
      final park = ParkModel.fromJson(
        _parkJson(
          regions: const ['US-WY', 'US-MT', 'US-ID'],
          bestMonths: const [9, 5],
        ),
      ).toDomain(unitedStates).getOrElse(() => fail('invalid'));
      expect(park.regions.items.map((r) => r.local), ['WY', 'MT', 'ID']);
      expect(park.bestMonths, {Month.may, Month.september});
    });

    test('a park of another country names its own regions', () {
      final canada = countryOf('CA', 'Canada');
      final park = ParkModel.fromJson(
        _parkJson(id: 'ca-banff', regions: const ['CA-AB'], sources: const {}),
      ).toDomain(canada).getOrElse(() => fail('invalid'));
      expect(park.country, canada);
      expect(park.sourceIds, isEmpty);
    });
  });

  group('ParkCatalogModel', () {
    ParkCatalogModel catalog(
      List<Map<String, dynamic>> parks, {
      String country = 'US',
      int schemaVersion = 2,
    }) => ParkCatalogModel.fromJson({
      'schemaVersion': schemaVersion,
      'country': country,
      'parks': parks,
    });

    test('keeps the valid parks, sorted by name', () {
      final model = catalog([
        _parkJson(),
        _parkJson(id: 'acadia', name: 'Acadia', regions: const ['US-ME']),
        _parkJson(id: 'bad', name: ''),
      ]);
      final domain = model
          .toDomain(unitedStates)
          .getOrElse(() => fail('invalid'));
      expect(domain.country, unitedStates);
      expect(domain.parks.items.map((p) => p.name.value), ['Acadia', 'Zion']);
      expect(model.invalidParkIds(unitedStates), ['bad']);
    });

    test('is invalid with no valid park', () {
      final model = catalog([_parkJson(id: 'bad', name: '')]);
      expect(model.toDomain(unitedStates), const None());
    });

    test("is invalid when it is another country's file", () {
      expect(
        catalog([_parkJson()], country: 'CA').toDomain(unitedStates),
        const None(),
      );
    });

    test('refuses other file formats', () {
      for (final version in [1, 3]) {
        expect(
          catalog([_parkJson()], schemaVersion: version).toDomain(unitedStates),
          const None(),
          reason: '$version',
        );
      }
    });
  });

  group('CountryIndexModel', () {
    CountryIndexModel index(
      List<Map<String, String>> countries, {
      int schemaVersion = 1,
    }) => CountryIndexModel.fromJson({
      'schemaVersion': schemaVersion,
      'countries': countries,
    });

    test('keeps valid countries in order, each once', () {
      final model = index([
        {'code': 'US', 'name': 'United States'},
        {'code': 'usa', 'name': 'Bad'},
        {'code': 'CA', 'name': 'Canada'},
        {'code': 'US', 'name': 'Again'},
      ]);
      expect(
        model.toDomain().map((c) => c.items.map((c) => c.code).toList()),
        isA<Some<List<String>>>().having((s) => s.value, 'codes', ['US', 'CA']),
      );
      expect(model.invalidCodes, ['usa']);
    });

    test('is invalid with no valid country or of a newer format', () {
      expect(index([]).toDomain(), const None());
      expect(
        index([
          {'code': 'US', 'name': 'United States'},
        ], schemaVersion: 2).toDomain(),
        const None(),
      );
    });

    test('round-trips through JSON', () {
      final model = index([
        {'code': 'US', 'name': 'United States'},
      ]);
      expect(CountryIndexModel.fromJson(model.toJson()), model);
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
