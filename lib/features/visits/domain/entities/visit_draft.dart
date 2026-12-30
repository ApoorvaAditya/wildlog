import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/visits/domain/entities/activity.dart';
import 'package:wildlog/features/visits/domain/entities/photo_ref.dart';
import 'package:wildlog/features/visits/domain/entities/souvenirs.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/value_objects/person_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/place_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_dates.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_rating.dart';

part 'visit_draft.freezed.dart';

/// A visit as the user filled it in, before it is saved. Saving gives it an
/// id (when [id] is `None`, it is a new visit) and the time it was saved.
@freezed
abstract class VisitDraft with _$VisitDraft {
  /// Creates a draft from already-validated parts.
  const factory({
    required Option<UniqueId> id,
    required ParkId parkId,
    required VisitDates dates,
    required Option<VisitNotes> notes,
    required Option<VisitRating> rating,
    required List<PersonName> companions,
    required List<Activity> activities,
    required List<PhotoRef> photos,
    required Option<PlaceName> stayedAt,
    required Souvenirs souvenirs,
  }) = _VisitDraft;

  const new _();

  /// A draft that edits [visit].
  factory of(Visit visit) => VisitDraft(
    id: Some(visit.id),
    parkId: visit.parkId,
    dates: visit.dates,
    notes: visit.notes,
    rating: visit.rating,
    companions: visit.companions,
    activities: visit.activities,
    photos: visit.photos,
    stayedAt: visit.stayedAt,
    souvenirs: visit.souvenirs,
  );

  /// The visit this draft saves as, with [id] and [savedAt].
  Visit toVisit({required UniqueId id, required DateTime savedAt}) => Visit(
    id: id,
    parkId: parkId,
    dates: dates,
    notes: notes,
    rating: rating,
    companions: companions,
    activities: activities,
    photos: photos,
    stayedAt: stayedAt,
    souvenirs: souvenirs,
    updatedAt: savedAt,
  );
}
