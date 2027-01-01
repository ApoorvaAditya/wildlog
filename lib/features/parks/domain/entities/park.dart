import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/established_year.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_description.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_designation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_name.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_photo.dart';
import 'package:wildlog/features/parks/domain/value_objects/region_code.dart';
import 'package:wildlog/features/parks/domain/value_objects/source_id.dart';

part 'park.freezed.dart';

/// A park from a park data file. Holds value objects only, so it is always
/// valid; it lies in at least one region of its [country].
@freezed
abstract class Park with _$Park {
  /// Creates a park from already-validated parts.
  const factory({
    required ParkId id,
    required ParkName name,
    required Country country,
    required NonEmptyList<RegionCode> regions,
    required GeoPoint location,
    required List<SourceId> sourceIds,
    required EstablishedYear established,
    required Set<Month> bestMonths,
    @Default(ParkDesignation.nationalPark) ParkDesignation designation,
    @Default(None()) Option<ParkDescription> description,
    @Default(None()) Option<ParkPhoto> photo,
  }) = _Park;

  const new _();

  /// The park's id in [source]'s data, if it has one.
  Option<SourceId> sourceId(String source) => Option.fromNullable(
    sourceIds.where((s) => s.source == source).firstOrNull,
  );
}
