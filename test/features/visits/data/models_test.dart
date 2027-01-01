import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/visits/data/models/visit_model.dart';
import 'package:wildlog/features/visits/data/models/visit_store_model.dart';

import '../../parks/helpers.dart';
import '../helpers.dart';

void main() {
  group('VisitModel', () {
    test('round-trips a visit with every field through JSON', () {
      final visit = fullVisit();
      final json = VisitModel.fromDomain(visit).toJson();
      expect(VisitModel.fromJson(json).toDomain(), Some(visit));
    });

    test('leaves out absent fields on the wire', () {
      final json = VisitModel.fromDomain(visitOf()).toJson();
      expect(json.containsKey('notes'), isFalse);
      expect(json.containsKey('stayedAt'), isFalse);
    });

    test('loads a visit stored with a rating, and drops the key', () {
      // Visits saved before ratings were removed still hold one.
      final visit = fullVisit();
      final store = VisitStoreModel.fromJson({
        'visits': {
          visit.id.value: {
            ...VisitModel.fromDomain(visit).toJson(),
            'rating': 5,
          },
        },
      });
      expect(store.toDomain(), [visit]);
      expect(store.invalidCount, 0);
      final saved = VisitModel.fromDomain(store.toDomain().single).toJson();
      expect(saved.containsKey('rating'), isFalse);
    });

    test('is None when any field is invalid', () {
      final valid = VisitModel.fromDomain(fullVisit());
      for (final broken in [
        valid.copyWith(id: 'nope'),
        valid.copyWith(parkId: ''),
        valid.copyWith(firstDay: '2026-13-01'),
        valid.copyWith(lastDay: 'later'),
        valid.copyWith(lastDay: '2026-01-01'),
        valid.copyWith(notes: ' '),
        valid.copyWith(companions: ['']),
        valid.copyWith(stayedAt: ''),
        valid.copyWith(activities: [valid.activities.first.copyWith(name: '')]),
        valid.copyWith(
          photos: [const PhotoRefModel(kind: 'film', value: 'x')],
        ),
      ]) {
        expect(broken.toDomain(), const None(), reason: '$broken');
      }
    });
  });

  group('ActivityModel', () {
    test('is None when a part is invalid', () {
      final valid = VisitModel.fromDomain(fullVisit()).activities.first;
      for (final broken in [
        valid.copyWith(id: 'x'),
        valid.copyWith(date: 'soon'),
        valid.copyWith(notes: ''),
        valid.copyWith(allTrailsUrl: 'https://example.com/trail'),
        valid.copyWith(
          stats: const TrailStatsModel(
            distanceMeters: -1,
            elevationGainMeters: 0,
            durationSeconds: 0,
          ),
        ),
      ]) {
        expect(broken.toDomain(), const None(), reason: '$broken');
      }
    });
  });

  group('PhotoRefModel', () {
    test('the kinds are pinned: they are on disk', () {
      expect(PhotoRefModel.deviceKind, 'device');
      expect(PhotoRefModel.albumKind, 'google_photos_album');
    });

    test('an invalid value of a known kind is None', () {
      expect(
        const PhotoRefModel(kind: 'device', value: 'a b').toDomain(),
        const None(),
      );
      expect(
        const PhotoRefModel(kind: 'google_photos_album', value: 'x').toDomain(),
        const None(),
      );
    });
  });

  group('VisitStoreModel', () {
    test('lists valid visits newest first and counts the rest', () {
      final older = visitOf(first: '2025-06-01');
      final newer = visitOf(id: 2, first: '2026-06-01');
      final sameDayLater = visitOf(
        id: 3,
        first: '2026-06-01',
        updatedAt: testNow.add(const Duration(minutes: 1)),
      );
      final store = VisitStoreModel(
        visits: {
          for (final visit in [older, newer, sameDayLater])
            visit.id.value: VisitModel.fromDomain(visit),
          'bad': VisitModel.fromDomain(older).copyWith(id: 'bad'),
        },
      );
      expect(store.toDomain(), [sameDayLater, newer, older]);
      expect(store.invalidCount, 1);
    });

    test('round-trips through JSON', () {
      final store = VisitStoreModel(
        visits: {'a': VisitModel.fromDomain(fullVisit())},
      );
      expect(VisitStoreModel.fromJson(store.toJson()), store);
    });
  });
}
