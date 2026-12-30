import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/established_year.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/domain/value_objects/nps_code.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_name.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/domain/value_objects/us_region.dart';

/// A valid [ParkId]; fails the test otherwise.
ParkId parkIdOf(String id) => ParkId.create(id).getOrElse((f) => fail('$f'));

/// A valid park. Defaults describe Zion.
Park parkOf({
  String id = 'zion',
  String name = 'Zion',
  List<UsRegion> regions = const [UsRegion.utah],
  double latitude = 37.3,
  double longitude = -113.05,
  String npsCode = 'zion',
  int established = 1919,
  Set<Month> bestMonths = const {Month.april, Month.october},
}) => Park(
  id: parkIdOf(id),
  name: ParkName.create(name).getOrElse((f) => fail('$f')),
  country: Country.unitedStates,
  regions: NonEmptyList.fromList(regions).getOrElse(() => fail('no region')),
  location: GeoPoint.create(
    latitude: latitude,
    longitude: longitude,
  ).getOrElse((f) => fail('$f')),
  npsCode: NpsCode.create(npsCode).getOrElse((f) => fail('$f')),
  established: EstablishedYear.create(established).getOrElse((f) => fail('$f')),
  bestMonths: bestMonths,
);

/// Zion (Utah), Yosemite (California) and American Samoa, which is off the
/// map.
final List<Park> sampleParks = [
  parkOf(),
  parkOf(
    id: 'yosemite',
    name: 'Yosemite',
    regions: const [UsRegion.california],
    latitude: 37.83,
    longitude: -119.5,
    npsCode: 'yose',
    established: 1890,
  ),
  parkOf(
    id: 'american-samoa',
    name: 'American Samoa',
    regions: const [UsRegion.americanSamoa],
    latitude: -14.25,
    longitude: -170.68,
    npsCode: 'npsa',
    established: 1988,
    bestMonths: const {},
  ),
];

/// A catalog of [parks] (sorted by name, like the repository does).
ParkCatalog catalogOf([List<Park>? parks]) => ParkCatalog(
  country: Country.unitedStates,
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
