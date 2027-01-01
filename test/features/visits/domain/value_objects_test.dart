import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/visits/domain/value_objects/activity_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/all_trails_url.dart';
import 'package:wildlog/features/visits/domain/value_objects/device_photo_id.dart';
import 'package:wildlog/features/visits/domain/value_objects/google_photos_album_url.dart';
import 'package:wildlog/features/visits/domain/value_objects/person_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/place_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/trail_stats.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_dates.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

CalendarDate _day(String iso) =>
    CalendarDate.parse(iso).getOrElse((f) => fail('$f'));

/// Runs the shared checks of a trimmed, length-limited text.
void _checkText<T>(
  String name,
  Either<ValueFailure<int>, T> Function(String) create,
  String Function(T) valueOf,
  int maxLength,
) {
  group(name, () {
    test('trims', () {
      expect(create('  Sam ').map(valueOf), const Right<Never, String>('Sam'));
    });

    test('rejects blank text', () {
      expect(
        create(' \n'),
        Left<ValueFailure<int>, T>(
          const ValueFailure.belowMinimum(failedValue: 0, min: 1),
        ),
      );
    });

    test('accepts $maxLength characters and no more', () {
      expect(create('a' * maxLength).isRight(), isTrue);
      expect(
        create('a' * (maxLength + 1)),
        Left<ValueFailure<int>, T>(
          ValueFailure.aboveMaximum(failedValue: maxLength + 1, max: maxLength),
        ),
      );
    });
  });
}

void main() {
  _checkText('VisitNotes', VisitNotes.create, (v) => v.value, 10000);
  _checkText('PersonName', PersonName.create, (v) => v.value, 100);
  _checkText('PlaceName', PlaceName.create, (v) => v.value, 200);
  _checkText('ActivityName', ActivityName.create, (v) => v.value, 100);

  group('VisitDates limits', () {
    final today = _day('2026-12-30');
    VisitDates dates(String first, String last) => VisitDates.create(
      first: _day(first),
      last: _day(last),
    ).getOrElse((f) => fail('$f'));

    test('arriving on another day keeps the length', () {
      final visit = dates('2026-03-01', '2026-03-04');
      expect(
        visit.arrivingOn(_day('2026-01-30')),
        dates('2026-01-30', '2026-02-02'),
      );
      expect(
        visit.arrivingOn(_day('2026-12-31')),
        dates('2026-12-31', '2027-01-03'),
      );
    });

    test('leaving never comes before arriving', () {
      final visit = dates('2026-03-08', '2026-03-10');
      expect(
        visit.leavingOn(_day('2026-03-12')),
        dates('2026-03-08', '2026-03-12'),
      );
      expect(
        visit.leavingOn(_day('2026-03-01')),
        dates('2026-03-08', '2026-03-08'),
      );
    });

    test('arrive is from a century ago to today', () {
      expect(dates('2026-03-08', '2026-03-10').arriveLimits(today), (
        first: _day('1926-01-01'),
        last: today,
      ));
    });

    test('arrive widens to hold a stored day outside', () {
      expect(dates('1900-05-01', '1900-05-02').arriveLimits(today), (
        first: _day('1900-05-01'),
        last: today,
      ));
      expect(dates('2027-03-01', '2027-03-02').arriveLimits(today), (
        first: _day('1926-01-01'),
        last: _day('2027-03-01'),
      ));
    });

    test('leave is from arrive to 60 days later', () {
      expect(dates('2026-12-30', '2026-12-30').leaveLimits, (
        first: today,
        last: _day('2027-02-28'),
      ));
    });

    test('leave widens to hold a longer stay, also once moved', () {
      final long = dates('2026-01-01', '2026-04-01');
      expect(long.leaveLimits, (
        first: _day('2026-01-01'),
        last: _day('2026-04-01'),
      ));
      final moved = long.arrivingOn(_day('2025-01-01'));
      expect(moved.leaveLimits.last, _day('2025-04-01'));
    });
  });

  group('VisitDates', () {
    test('spans its days, both ends counted', () {
      final dates = VisitDates.create(
        first: _day('2026-03-08'),
        last: _day('2026-03-10'),
      ).getOrElse((f) => fail('$f'));
      expect(dates.dayCount, 3);
      expect(VisitDates.singleDay(_day('2026-03-08')).dayCount, 1);
    });

    test('rejects a last day before the first', () {
      expect(
        VisitDates.create(first: _day('2026-03-10'), last: _day('2026-03-08')),
        const Left<ValueFailure<String>, VisitDates>(
          ValueFailure.belowMinimum(
            failedValue: '2026-03-08',
            min: '2026-03-10',
          ),
        ),
      );
    });
  });

  group('AllTrailsUrl', () {
    test('accepts https links on alltrails.com', () {
      for (final url in [
        'https://www.alltrails.com/trail/us/utah/angels-landing',
        'https://alltrails.com/explore/recording/abc',
        ' https://www.alltrails.com/trail/x ',
      ]) {
        expect(AllTrailsUrl.create(url).isRight(), isTrue, reason: url);
      }
      expect(
        AllTrailsUrl.create('https://alltrails.com/x').map((u) => '$u'),
        const Right<Never, String>('https://alltrails.com/x'),
      );
    });

    test('rejects other sites and plain http', () {
      for (final url in [
        'http://www.alltrails.com/trail/x',
        'https://notalltrails.com/x',
        'https://alltrails.com.evil.example/x',
        'not a link',
      ]) {
        expect(AllTrailsUrl.create(url).isLeft(), isTrue, reason: url);
      }
    });
  });

  group('GooglePhotosAlbumUrl', () {
    test('accepts shared album links', () {
      for (final url in [
        'https://photos.app.goo.gl/AbCdEf123',
        'https://photos.google.com/share/xyz',
      ]) {
        expect(GooglePhotosAlbumUrl.create(url).isRight(), isTrue, reason: url);
      }
    });

    test('rejects other links', () {
      for (final url in [
        'http://photos.app.goo.gl/AbC',
        'https://drive.google.com/x',
        '',
      ]) {
        expect(GooglePhotosAlbumUrl.create(url).isLeft(), isTrue, reason: url);
      }
      expect(
        GooglePhotosAlbumUrl.create('https://photos.app.goo.gl/a')
            .map((u) => '$u'),
        const Right<Never, String>('https://photos.app.goo.gl/a'),
      );
    });
  });

  group('DevicePhotoId', () {
    test('is 1 to 256 characters without whitespace', () {
      expect(
        DevicePhotoId.create('ABC-123/L0/001').map((i) => i.value),
        const Right<Never, String>('ABC-123/L0/001'),
      );
      expect(DevicePhotoId.create('a' * 256).isRight(), isTrue);
      for (final id in ['', 'a b', 'a' * 257]) {
        expect(DevicePhotoId.create(id).isLeft(), isTrue, reason: id);
      }
    });
  });

  group('TrailStats', () {
    test('accepts a recorded hike', () {
      final stats = TrailStats.create(
        distanceMeters: 8690,
        elevationGainMeters: 453,
        duration: const Duration(hours: 4, minutes: 12),
      ).getOrElse((f) => fail('$f'));
      expect(stats.distanceMeters, 8690);
      expect(stats.elevationGainMeters, 453);
      expect(stats.duration, const Duration(hours: 4, minutes: 12));
    });

    test('rejects negative or non-finite numbers', () {
      expect(
        TrailStats.create(
          distanceMeters: -1,
          elevationGainMeters: 0,
          duration: Duration.zero,
        ),
        const Left<ValueFailure<double>, TrailStats>(
          ValueFailure.belowMinimum(failedValue: -1, min: 0),
        ),
      );
      expect(
        TrailStats.create(
          distanceMeters: 0,
          elevationGainMeters: double.nan,
          duration: Duration.zero,
        ).isLeft(),
        isTrue,
      );
      expect(
        TrailStats.create(
          distanceMeters: 0,
          elevationGainMeters: 0,
          duration: const Duration(seconds: -1),
        ).isLeft(),
        isTrue,
      );
    });
  });
}
