import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/established_year.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_designation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_name.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/domain/value_objects/region_code.dart';
import 'package:wildlog/features/parks/domain/value_objects/source_id.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';

/// A valid [ParkId]; fails the test otherwise.
ParkId parkIdOf(String id) => ParkId.create(id).getOrElse((f) => fail('$f'));

/// A valid country; fails the test otherwise.
Country countryOf(String code, [String name = 'United States']) =>
    Country.create(code: code, name: name).getOrElse((f) => fail('$f'));

/// The United States.
final Country unitedStates = countryOf('US');

/// A valid region of [country] (the US by default).
RegionCode regionOf(String code, [Country? country]) => RegionCode.create(
  code,
  country ?? unitedStates,
).getOrElse((f) => fail('$f'));

/// A valid park. Defaults describe Zion.
Park parkOf({
  String id = 'zion',
  String name = 'Zion',
  List<String> regions = const ['US-UT'],
  Country? country,
  double latitude = 37.3,
  double longitude = -113.05,
  String npsCode = 'zion',
  int established = 1919,
  Set<Month> bestMonths = const {Month.april, Month.october},
  ParkDesignation designation = ParkDesignation.nationalPark,
}) => Park(
  id: parkIdOf(id),
  name: ParkName.create(name).getOrElse((f) => fail('$f')),
  country: country ?? unitedStates,
  regions: NonEmptyList.fromList([
    for (final code in regions) regionOf(code, country),
  ]).getOrElse(() => fail('no region')),
  location: GeoPoint.create(
    latitude: latitude,
    longitude: longitude,
  ).getOrElse((f) => fail('$f')),
  sourceIds: [
    SourceId.create(
      source: SourceId.nps,
      id: npsCode,
    ).getOrElse((f) => fail('$f')),
  ],
  established: EstablishedYear.create(established).getOrElse((f) => fail('$f')),
  bestMonths: bestMonths,
  designation: designation,
);

/// Zion (Utah), Yosemite (California) and American Samoa, which has an
/// inset.
final List<Park> sampleParks = [
  parkOf(),
  parkOf(
    id: 'yosemite',
    name: 'Yosemite',
    regions: const ['US-CA'],
    latitude: 37.83,
    longitude: -119.5,
    npsCode: 'yose',
    established: 1890,
  ),
  parkOf(
    id: 'american-samoa',
    name: 'American Samoa',
    regions: const ['US-AS'],
    latitude: -14.25,
    longitude: -170.68,
    npsCode: 'npsa',
    established: 1988,
    bestMonths: const {},
    designation: ParkDesignation.nationalParkOf,
  ),
];

/// Lake Clark and Kenai Fjords, neighbours on the inset of Alaska.
final List<Park> alaskaParks = [
  parkOf(
    id: 'lake-clark',
    name: 'Lake Clark',
    regions: const ['US-AK'],
    latitude: 60.97,
    longitude: -153.42,
    npsCode: 'lacl',
  ),
  parkOf(
    id: 'kenai-fjords',
    name: 'Kenai Fjords',
    regions: const ['US-AK'],
    latitude: 60.19,
    longitude: -149.63,
    npsCode: 'kefj',
  ),
];

/// A park that is on no map.
final Park guamPark = parkOf(
  id: 'war-in-the-pacific',
  name: 'War in the Pacific',
  regions: const ['US-GU'],
  latitude: 13.45,
  longitude: 144.78,
  npsCode: 'wapa',
);

/// A catalog of [parks] (sorted by name, like the repository does).
ParkCatalog catalogOf([List<Park>? parks]) => ParkCatalog(
  country: unitedStates,
  parks: NonEmptyList.fromList(
    [...parks ?? sampleParks]
      ..sort((a, b) => a.name.value.compareTo(b.name.value)),
  ).getOrElse(() => fail('no parks')),
);

/// The moment every test status is set at.
final DateTime testNow = DateTime.utc(2026, 12, 29, 12);

/// Progress with [statuses] (park id to status), set at [testNow].
ParkProgress progressOf(Map<String, ParkStatus> statuses) =>
    statuses.entries.fold(
      ParkProgress.empty,
      (progress, e) => progress.withStatus(parkIdOf(e.key), e.value, testNow),
    );

/// The sample catalog with [statuses].
ParkOverview overviewOf([Map<String, ParkStatus> statuses = const {}]) =>
    ParkOverview(catalog: catalogOf(), progress: progressOf(statuses));

/// The parks screens' state once the sample overview with [statuses] is
/// loaded.
ParksState loadedOf([
  Map<String, ParkStatus> statuses = const {},
  Option<ParkFailure> saveFailure = const None(),
]) => ParksState.loaded(
  countries: NonEmptyList.fromList([unitedStates])
      .getOrElse(() => fail('no country')),
  overview: overviewOf(statuses),
  saveFailure: saveFailure,
);
