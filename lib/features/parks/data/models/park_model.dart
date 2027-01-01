import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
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

part 'park_model.freezed.dart';
part 'park_model.g.dart';

/// A park as written in a park data file. [regions] are ISO 3166-2 codes;
/// [sources] maps whose data (such as `nps`) to the park's id there. Raw and
/// unvalidated; [toDomain] validates. [designation] is written only for a park
/// that is not plainly a "National Park". [description] and [photo] may be
/// left out.
@freezed
abstract class ParkModel with _$ParkModel {
  /// Creates a model from raw fields.
  const factory({
    required String id,
    required String name,
    required List<String> regions,
    required Map<String, String> sources,
    required GeoPointModel location,
    required int established,
    required List<int> bestMonths,
    @Default('nationalPark') String designation,
    String? description,
    ParkPhotoModel? photo,
  }) = _ParkModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$ParkModelFromJson(json);

  /// The park in [country], or `None` when any field is invalid (an unknown
  /// region, month or designation included).
  Option<Park> toDomain(Country country) => _parkIn(country).flatMap(
    (park) =>
        _optional(
          description,
          (text) => ParkDescription.create(text).toOption(),
        ).flatMap(
          (description) => _optional(photo, (model) => model.toDomain()).map(
            (photo) => park.copyWith(description: description, photo: photo),
          ),
        ),
  );

  /// What is left out stays out; what is written has to be valid.
  static Option<Option<T>> _optional<R extends Object, T>(
    R? raw,
    Option<T> Function(R raw) validate,
  ) => Option.fromNullable(raw)
      .match(() => const Some(None()), (raw) => validate(raw).map(Some.new));

  Option<Park> _parkIn(Country country) {
    final regionCodes = _all(
      regions.map((r) => RegionCode.create(r, country).toOption()),
    );
    final sourceIds = _all(
      sources.entries.map(
        (e) => SourceId.create(source: e.key, id: e.value).toOption(),
      ),
    );
    final months = _all(bestMonths.map(Month.fromNumber));
    return ParkId.create(id).toOption().flatMap(
      (id) => ParkName.create(name).toOption().flatMap(
        (name) => sourceIds.flatMap(
          (sourceIds) => EstablishedYear.create(established).toOption().flatMap(
            (established) => location.toDomain().flatMap(
              (location) => regionCodes
                  .flatMap(NonEmptyList.fromList)
                  .flatMap(
                    (regions) => months.flatMap(
                      (months) => ParkDesignation.fromWireName(designation).map(
                        (designation) => Park(
                          id: id,
                          name: name,
                          country: country,
                          regions: regions,
                          location: location,
                          sourceIds: sourceIds,
                          established: established,
                          bestMonths: months.toSet(),
                          designation: designation,
                        ),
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

/// What the park data file says about a park's picture. [darkTop] is written
/// only when its upper edge is dark.
@freezed
abstract class ParkPhotoModel with _$ParkPhotoModel {
  /// Creates a model from raw fields.
  const factory({
    required String credit,
    required String alt,
    @Default(false) bool darkTop,
  }) = _ParkPhotoModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$ParkPhotoModelFromJson(json);

  /// The picture's facts, or `None` when either is empty or too long.
  Option<ParkPhoto> toDomain() =>
      ParkPhoto.create(credit: credit, alt: alt, isTopDark: darkTop).toOption();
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
