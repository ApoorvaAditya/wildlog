import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

part 'park_overview.freezed.dart';

/// The parks of a country together with the user's progress on them.
@freezed
abstract class ParkOverview with _$ParkOverview {
  /// Creates an overview.
  const factory({
    required ParkCatalog catalog,
    required ParkProgress progress,
  }) = _ParkOverview;

  const new _();

  /// The status of [park].
  ParkStatus statusOf(Park park) => progress.statusOf(park.id);

  /// How many of the catalog's parks have each status. Statuses of parks
  /// that are not in the catalog are not counted.
  Map<ParkStatus, int> get counts {
    final counts = {for (final status in ParkStatus.values) status: 0};
    for (final park in catalog.parks.items) {
      final status = statusOf(park);
      counts[status] = (counts[status] ?? 0) + 1;
    }
    return counts;
  }

  /// How many of the catalog's parks the user has been to.
  int get visitedCount =>
      catalog.parks.items.where((p) => statusOf(p).isVisited).length;

  /// How many parks the catalog has.
  int get totalCount => catalog.parks.length;
}
