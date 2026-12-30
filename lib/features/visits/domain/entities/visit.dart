import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/visits/domain/entities/activity.dart';
import 'package:wildlog/features/visits/domain/entities/photo_ref.dart';
import 'package:wildlog/features/visits/domain/entities/souvenirs.dart';
import 'package:wildlog/features/visits/domain/value_objects/person_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/place_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_dates.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_rating.dart';

part 'visit.freezed.dart';

/// One visit to a park, as the user logged it. A park can have many.
///
/// [updatedAt] is when it was last changed: sync keeps the latest edit.
@freezed
abstract class Visit with _$Visit {
  /// Creates a visit from already-validated parts.
  const factory({
    required UniqueId id,
    required ParkId parkId,
    required VisitDates dates,
    required Option<VisitNotes> notes,
    required Option<VisitRating> rating,
    required List<PersonName> companions,
    required List<Activity> activities,
    required List<PhotoRef> photos,
    required Option<PlaceName> stayedAt,
    required Souvenirs souvenirs,
    required DateTime updatedAt,
  }) = _Visit;
}
