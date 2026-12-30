import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

part 'park_status_entry.freezed.dart';

/// The status the user gave a park, and when they set it. [updatedAt] lets
/// sync keep the latest edit.
@freezed
abstract class ParkStatusEntry with _$ParkStatusEntry {
  /// Creates an entry.
  const factory({required ParkStatus status, required DateTime updatedAt}) =
      _ParkStatusEntry;
}
