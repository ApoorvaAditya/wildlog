import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/visits/domain/entities/activity.dart';
import 'package:wildlog/features/visits/domain/entities/photo_ref.dart';
import 'package:wildlog/features/visits/domain/entities/souvenirs.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/value_objects/activity_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/all_trails_url.dart';
import 'package:wildlog/features/visits/domain/value_objects/device_photo_id.dart';
import 'package:wildlog/features/visits/domain/value_objects/google_photos_album_url.dart';
import 'package:wildlog/features/visits/domain/value_objects/person_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/place_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/trail_stats.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_dates.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_rating.dart';

import '../parks/helpers.dart';

/// The [n]th id, the same as the [n]th of a `SequentialIdGenerator`.
UniqueId idOf(int n) =>
    UniqueId.fromBytes([...List<int>.filled(14, 0), (n >> 8) & 0xff, n & 0xff]);

/// A valid day.
CalendarDate dayOf(String iso) =>
    CalendarDate.parse(iso).getOrElse((f) => fail('$f'));

/// Valid days of a visit.
VisitDates datesOf(String first, [String? last]) => VisitDates.create(
  first: dayOf(first),
  last: dayOf(last ?? first),
).getOrElse((f) => fail('$f'));

/// A valid album link.
const String albumLink = 'https://photos.app.goo.gl/abc123';

/// A valid AllTrails link.
const String trailLink =
    'https://www.alltrails.com/trail/us/utah/angels-landing';

/// A visit with nothing but its days. Defaults to Zion on Dec 1, 2026.
Visit visitOf({
  int id = 1,
  String park = 'zion',
  String first = '2026-12-01',
  String? last,
  DateTime? updatedAt,
  List<String> companions = const [],
}) => Visit(
  id: idOf(id),
  parkId: parkIdOf(park),
  dates: datesOf(first, last),
  notes: const None(),
  rating: const None(),
  companions: [
    for (final name in companions)
      PersonName.create(name).getOrElse((f) => fail('$f')),
  ],
  activities: const [],
  photos: const [],
  stayedAt: const None(),
  souvenirs: Souvenirs.none,
  updatedAt: updatedAt ?? testNow,
);

/// A visit with every field set.
Visit fullVisit() => Visit(
  id: idOf(7),
  parkId: parkIdOf('zion'),
  dates: datesOf('2026-04-10', '2026-04-12'),
  notes: Some(VisitNotes.create('Windy').getOrElse((f) => fail('$f'))),
  rating: Some(VisitRating.create(4).getOrElse((f) => fail('$f'))),
  companions: [PersonName.create('Sam').getOrElse((f) => fail('$f'))],
  activities: [
    Activity(
      id: idOf(8),
      name: ActivityName.create('Angels Landing').getOrElse((f) => fail('$f')),
      date: Some(dayOf('2026-04-11')),
      notes: Some(VisitNotes.create('Chains').getOrElse((f) => fail('$f'))),
      allTrails: Some(
        AllTrailsUrl.create(trailLink).getOrElse((f) => fail('$f')),
      ),
      stats: Some(
        TrailStats.create(
          distanceMeters: 8000,
          elevationGainMeters: 450,
          duration: const Duration(hours: 4),
        ).getOrElse((f) => fail('$f')),
      ),
    ),
  ],
  photos: [
    PhotoRef.device(DevicePhotoId.create('ph-1').getOrElse((f) => fail('$f'))),
    PhotoRef.googlePhotosAlbum(
      GooglePhotosAlbumUrl.create(albumLink).getOrElse((f) => fail('$f')),
    ),
  ],
  stayedAt: Some(PlaceName.create('Watchman').getOrElse((f) => fail('$f'))),
  souvenirs: const Souvenirs(passportStamp: true, magnet: true),
  updatedAt: testNow,
);
