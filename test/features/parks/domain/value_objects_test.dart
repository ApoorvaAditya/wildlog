import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/established_year.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/domain/value_objects/nps_code.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_name.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/domain/value_objects/us_region.dart';

void main() {
  group('UsRegion', () {
    test('has the 50 states, DC and five territories, with unique codes', () {
      expect(UsRegion.values, hasLength(56));
      expect(UsRegion.values.map((r) => r.code).toSet(), hasLength(56));
    });

    test('codes are pinned: they are written in data files', () {
      expect(UsRegion.california.code, 'CA');
      expect(UsRegion.districtOfColumbia.code, 'DC');
      expect(UsRegion.virginIslands.code, 'VI');
      expect(UsRegion.americanSamoa.code, 'AS');
    });

    test('fromCode finds every region and nothing else', () {
      for (final region in UsRegion.values) {
        expect(UsRegion.fromCode(region.code), Some(region));
      }
      expect(UsRegion.fromCode('ca'), const None());
      expect(UsRegion.fromCode('XX'), const None());
    });
  });

  group('Country', () {
    test('fromCode reads the ISO code', () {
      expect(Country.fromCode('US'), const Some(Country.unitedStates));
      expect(Country.fromCode('CA'), const None());
    });
  });

  group('Month', () {
    test('numbers run from 1 to 12', () {
      expect(Month.january.number, 1);
      expect(Month.december.number, 12);
    });

    test('fromNumber accepts 1 to 12 only', () {
      for (final month in Month.values) {
        expect(Month.fromNumber(month.number), Some(month));
      }
      expect(Month.fromNumber(0), const None());
      expect(Month.fromNumber(13), const None());
    });
  });

  group('ParkStatus', () {
    test('wire names are pinned: they are stored', () {
      expect(
        {for (final s in ParkStatus.values) s: s.wireName},
        {
          ParkStatus.completed: 'completed',
          ParkStatus.mostlyComplete: 'mostly_complete',
          ParkStatus.needToGoBack: 'need_to_go_back',
          ParkStatus.notVisited: 'not_visited',
        },
      );
    });

    test('fromWireName reads every status and nothing else', () {
      for (final status in ParkStatus.values) {
        expect(ParkStatus.fromWireName(status.wireName), Some(status));
      }
      expect(ParkStatus.fromWireName('visited'), const None());
    });

    test('every status but not visited counts as visited', () {
      expect(ParkStatus.values.where((s) => s.isVisited), [
        ParkStatus.completed,
        ParkStatus.mostlyComplete,
        ParkStatus.needToGoBack,
      ]);
    });
  });

  group('ParkId', () {
    test('accepts slugs', () {
      for (final id in ['zion', 'grand-teton', 'a', 'wrangell-st-elias']) {
        expect(ParkId.create(id).map((v) => v.value), Right<Never, String>(id));
      }
    });

    test('rejects anything else', () {
      for (final id in [
        '',
        'Zion',
        '-zion',
        'zion-',
        'grand teton',
        'a' * 65,
      ]) {
        expect(
          ParkId.create(id),
          Left<ValueFailure<String>, ParkId>(
            ValueFailure.invalidFormat(failedValue: id),
          ),
        );
      }
    });
  });

  group('ParkName', () {
    test('trims', () {
      expect(
        ParkName.create('  Zion ').map((n) => n.value),
        const Right<Never, String>('Zion'),
      );
    });

    test('rejects blank and long names with their length', () {
      expect(
        ParkName.create('  '),
        const Left<ValueFailure<int>, ParkName>(
          ValueFailure.belowMinimum(failedValue: 0, min: 1),
        ),
      );
      expect(
        ParkName.create('a' * 81),
        const Left<ValueFailure<int>, ParkName>(
          ValueFailure.aboveMaximum(failedValue: 81, max: 80),
        ),
      );
    });
  });

  group('NpsCode', () {
    test('is four lowercase letters', () {
      expect(NpsCode.create('yose').isRight(), isTrue);
      for (final code in ['YOSE', 'yos', 'yosem', 'yo5e']) {
        expect(NpsCode.create(code).isLeft(), isTrue, reason: code);
      }
    });
  });

  group('GeoPoint', () {
    test('accepts points in range', () {
      final point = GeoPoint.create(
        latitude: -14.25,
        longitude: -170.68,
      ).getOrElse((f) => fail('$f'));
      expect((point.latitude, point.longitude), (-14.25, -170.68));
    });

    test('rejects out-of-range and non-finite values', () {
      expect(
        GeoPoint.create(latitude: 91, longitude: 0),
        const Left<ValueFailure<double>, GeoPoint>(
          ValueFailure.aboveMaximum(failedValue: 91, max: 90),
        ),
      );
      expect(
        GeoPoint.create(latitude: 0, longitude: -181),
        const Left<ValueFailure<double>, GeoPoint>(
          ValueFailure.belowMinimum(failedValue: -181, min: -180),
        ),
      );
      expect(
        GeoPoint.create(latitude: double.nan, longitude: 0).isLeft(),
        isTrue,
      );
      expect(
        GeoPoint.create(latitude: 0, longitude: double.infinity).isLeft(),
        isTrue,
      );
    });
  });

  group('EstablishedYear', () {
    test('accepts 1872 to 2200', () {
      expect(
        EstablishedYear.create(1872).map((y) => y.value),
        const Right<Never, int>(1872),
      );
      expect(
        EstablishedYear.create(1871),
        const Left<ValueFailure<int>, EstablishedYear>(
          ValueFailure.belowMinimum(failedValue: 1871, min: 1872),
        ),
      );
      expect(
        EstablishedYear.create(2201),
        const Left<ValueFailure<int>, EstablishedYear>(
          ValueFailure.aboveMaximum(failedValue: 2201, max: 2200),
        ),
      );
    });
  });
}
