import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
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

part 'visit_model.freezed.dart';
part 'visit_model.g.dart';

/// Every value, or `None` when any is `None`.
Option<List<T>> _all<T>(Iterable<Option<T>> options) =>
    options.fold<Option<List<T>>>(
      const Some([]),
      (all, option) => all.flatMap((list) => option.map((v) => [...list, v])),
    );

/// `Some(None)` for an absent value, `Some(Some(v))` for a valid one and
/// `None` for an invalid one.
Option<Option<V>> _optional<T, V>(T? raw, Option<V> Function(T) parse) =>
    switch (raw) {
      null => const Some(None()),
      final T value => parse(value).map(Some.new),
    };

/// A stored visit. Raw and unvalidated; [toDomain] validates. Field names
/// are the wire format: they are on disk and will be synced.
@freezed
abstract class VisitModel with _$VisitModel {
  /// Creates a model from raw fields.
  // freezed copies this onto the generated class; without it the nested
  // models would not be encoded.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true, includeIfNull: false)
  const factory({
    required String id,
    required String parkId,
    required String firstDay,
    required String lastDay,
    required List<String> companions,
    required List<ActivityModel> activities,
    required List<PhotoRefModel> photos,
    required bool passportStamp,
    required bool magnet,
    required DateTime updatedAt,
    String? notes,
    int? rating,
    String? stayedAt,
  }) = _VisitModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$VisitModelFromJson(json);

  /// Builds a model from a domain [visit]. Cannot fail.
  factory fromDomain(Visit visit) => VisitModel(
    id: visit.id.value,
    parkId: visit.parkId.value,
    firstDay: visit.dates.first.iso,
    lastDay: visit.dates.last.iso,
    notes: visit.notes.map((n) => n.value).toNullable(),
    rating: visit.rating.map((r) => r.value).toNullable(),
    companions: [for (final c in visit.companions) c.value],
    activities: [for (final a in visit.activities) ActivityModel.fromDomain(a)],
    photos: [for (final p in visit.photos) PhotoRefModel.fromDomain(p)],
    stayedAt: visit.stayedAt.map((s) => s.value).toNullable(),
    passportStamp: visit.souvenirs.passportStamp,
    magnet: visit.souvenirs.magnet,
    updatedAt: visit.updatedAt.toUtc(),
  );

  /// The visit, or `None` when any field is invalid.
  Option<Visit> toDomain() => Option.Do(($) {
    final dates = $(
      CalendarDate.parse(firstDay).toOption().flatMap(
        (first) => CalendarDate.parse(lastDay).toOption().flatMap(
          (last) => VisitDates.create(first: first, last: last).toOption(),
        ),
      ),
    );
    return Visit(
      id: $(UniqueId.create(id).toOption()),
      parkId: $(ParkId.create(parkId).toOption()),
      dates: dates,
      notes: $(_optional(notes, (n) => VisitNotes.create(n).toOption())),
      rating: $(_optional(rating, (r) => VisitRating.create(r).toOption())),
      companions: $(
        _all(companions.map((c) => PersonName.create(c).toOption())),
      ),
      activities: $(_all(activities.map((a) => a.toDomain()))),
      photos: $(_all(photos.map((p) => p.toDomain()))),
      stayedAt: $(_optional(stayedAt, (s) => PlaceName.create(s).toOption())),
      souvenirs: Souvenirs(passportStamp: passportStamp, magnet: magnet),
      updatedAt: updatedAt,
    );
  });
}

/// A stored activity. Raw and unvalidated.
@freezed
abstract class ActivityModel with _$ActivityModel {
  /// Creates a model from raw fields.
  // freezed copies this onto the generated class.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true, includeIfNull: false)
  const factory({
    required String id,
    required String name,
    String? date,
    String? notes,
    String? allTrailsUrl,
    TrailStatsModel? stats,
  }) = _ActivityModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$ActivityModelFromJson(json);

  /// Builds a model from a domain [activity]. Cannot fail.
  factory fromDomain(Activity activity) => ActivityModel(
    id: activity.id.value,
    name: activity.name.value,
    date: activity.date.map((d) => d.iso).toNullable(),
    notes: activity.notes.map((n) => n.value).toNullable(),
    allTrailsUrl: activity.allTrails.map((u) => '$u').toNullable(),
    stats: activity.stats.map(TrailStatsModel.fromDomain).toNullable(),
  );

  /// The activity, or `None` when any field is invalid.
  Option<Activity> toDomain() => Option.Do(
    ($) => Activity(
      id: $(UniqueId.create(id).toOption()),
      name: $(ActivityName.create(name).toOption()),
      date: $(_optional(date, (d) => CalendarDate.parse(d).toOption())),
      notes: $(_optional(notes, (n) => VisitNotes.create(n).toOption())),
      allTrails: $(
        _optional(allTrailsUrl, (u) => AllTrailsUrl.create(u).toOption()),
      ),
      stats: $(_optional(stats, (s) => s.toDomain())),
    ),
  );
}

/// Stored hike numbers. Raw and unvalidated.
@freezed
abstract class TrailStatsModel with _$TrailStatsModel {
  /// Creates a model from raw fields.
  const factory({
    required double distanceMeters,
    required double elevationGainMeters,
    required int durationSeconds,
  }) = _TrailStatsModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$TrailStatsModelFromJson(json);

  /// Builds a model from domain [stats]. Cannot fail.
  factory fromDomain(TrailStats stats) => TrailStatsModel(
    distanceMeters: stats.distanceMeters,
    elevationGainMeters: stats.elevationGainMeters,
    durationSeconds: stats.duration.inSeconds,
  );

  /// The stats, or `None` when any number is invalid.
  Option<TrailStats> toDomain() => TrailStats.create(
    distanceMeters: distanceMeters,
    elevationGainMeters: elevationGainMeters,
    duration: Duration(seconds: durationSeconds),
  ).toOption();
}

/// A stored photo reference: [kind] is `device` or `google_photos_album`.
@freezed
abstract class PhotoRefModel with _$PhotoRefModel {
  /// Creates a model from raw fields.
  const factory({required String kind, required String value}) = _PhotoRefModel;

  /// Builds a model from a domain [photo]. Cannot fail.
  factory fromDomain(PhotoRef photo) => switch (photo) {
    DevicePhotoRef(:final id) => PhotoRefModel(
      kind: deviceKind,
      value: id.value,
    ),
    GooglePhotosAlbumRef(:final url) => PhotoRefModel(
      kind: albumKind,
      value: '$url',
    ),
  };

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$PhotoRefModelFromJson(json);

  /// Wire name of a photo in the phone's library. Pinned by a test.
  static const String deviceKind = 'device';

  /// Wire name of a shared Google Photos album. Pinned by a test.
  static const String albumKind = 'google_photos_album';

  /// The reference, or `None` for an unknown kind or invalid value.
  Option<PhotoRef> toDomain() => switch (kind) {
    deviceKind => DevicePhotoId.create(value).toOption().map(PhotoRef.device),
    albumKind => GooglePhotosAlbumUrl.create(
      value,
    ).toOption().map(PhotoRef.googlePhotosAlbum),
    _ => const None(),
  };
}
