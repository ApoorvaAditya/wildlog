import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park_status_entry.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

part 'park_progress.freezed.dart';

/// The statuses the user has set. A park without an entry is not visited.
@freezed
abstract class ParkProgress with _$ParkProgress {
  /// Creates progress from the user's [entries].
  const factory({required Map<ParkId, ParkStatusEntry> entries}) =
      _ParkProgress;

  const new _();

  /// Nothing set yet.
  static const ParkProgress empty = ParkProgress(entries: {});

  /// The status of the park with [id].
  ParkStatus statusOf(ParkId id) =>
      entries[id]?.status ?? ParkStatus.notVisited;

  /// This progress with [id] set to [status] at [at].
  ParkProgress withStatus(ParkId id, ParkStatus status, DateTime at) =>
      ParkProgress(
        entries: {
          ...entries,
          id: ParkStatusEntry(status: status, updatedAt: at),
        },
      );
}
