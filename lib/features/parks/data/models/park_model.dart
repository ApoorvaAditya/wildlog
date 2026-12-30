import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/established_year.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/domain/value_objects/nps_code.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_name.dart';
import 'package:wildlog/features/parks/domain/value_objects/us_region.dart';

part 'park_model.freezed.dart';
part 'park_model.g.dart';

/// A park as written in the park data file. Raw and unvalidated; [toDomain]
/// validates.
@freezed
abstract class ParkModel with _$ParkModel {
  /// Creates a model from raw fields.
  const factory({
    required String id,
    required String name,
    required String npsCode,
    required List<String> states,
    required GeoPointModel location,
    required int established,
    required List<int> bestMonths,
  }) = _ParkModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$ParkModelFromJson(json);

  /// The park in [country], or `None` when any field is invalid (an unknown
  /// region or month included).
  Option<Park> toDomain(Country country) {
    final regions = _all(states.map(UsRegion.fromCode));
    final months = _all(bestMonths.map(Month.fromNumber));
    return ParkId.create(id).toOption().flatMap(
      (id) => ParkName.create(name).toOption().flatMap(
        (name) => NpsCode.create(npsCode).toOption().flatMap(
          (npsCode) => EstablishedYear.create(established).toOption().flatMap(
            (established) => location.toDomain().flatMap(
              (location) => regions
                  .flatMap(NonEmptyList.fromList)
                  .flatMap(
                    (regions) => months.map(
                      (months) => Park(
                        id: id,
                        name: name,
                        country: country,
                        regions: regions,
                        location: location,
                        npsCode: npsCode,
                        established: established,
                        bestMonths: months.toSet(),
                      ),
                    ),
                  ),
            ),
          ),
        ),
      ),
    );
  }

  /// Every value, or `None` when any is `None`.
  static Option<List<T>> _all<T>(Iterable<Option<T>> options) =>
      options.fold<Option<List<T>>>(
        const Some([]),
        (all, option) => all.flatMap((list) => option.map((v) => [...list, v])),
      );
}

/// A point as written in the park data file.
@freezed
abstract class GeoPointModel with _$GeoPointModel {
  /// Creates a model from raw fields.
  const factory({required double lat, required double lng}) = _GeoPointModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$GeoPointModelFromJson(json);

  /// The point, or `None` when out of range.
  Option<GeoPoint> toDomain() =>
      GeoPoint.create(latitude: lat, longitude: lng).toOption();
}
