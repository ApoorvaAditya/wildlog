import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/visits/domain/value_objects/activity_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/all_trails_url.dart';
import 'package:wildlog/features/visits/domain/value_objects/trail_stats.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

part 'activity.freezed.dart';

/// Something the user did on a visit, of any kind, added at any time. A hike
/// can carry its AllTrails link and the stats of an imported GPX file.
@freezed
abstract class Activity with _$Activity {
  /// Creates an activity from already-validated parts.
  const factory({
    required UniqueId id,
    required ActivityName name,
    required Option<CalendarDate> date,
    required Option<VisitNotes> notes,
    required Option<AllTrailsUrl> allTrails,
    required Option<TrailStats> stats,
  }) = _Activity;
}
