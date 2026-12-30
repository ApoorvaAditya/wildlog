import 'package:app_core/app_core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/established_year.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/domain/value_objects/nps_code.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_name.dart';
import 'package:wildlog/features/parks/domain/value_objects/us_region.dart';

part 'park.freezed.dart';

/// A park from the park data file. Holds value objects only, so it is always
/// valid; it lies in at least one region.
@freezed
abstract class Park with _$Park {
  /// Creates a park from already-validated parts.
  const factory({
    required ParkId id,
    required ParkName name,
    required Country country,
    required NonEmptyList<UsRegion> regions,
    required GeoPoint location,
    required NpsCode npsCode,
    required EstablishedYear established,
    required Set<Month> bestMonths,
  }) = _Park;
}
