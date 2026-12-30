import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/entities/park_status_entry.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

part 'park_progress_model.freezed.dart';
part 'park_progress_model.g.dart';

/// The stored statuses: park id to entry. Raw and unvalidated.
@freezed
abstract class ParkProgressModel with _$ParkProgressModel {
  /// Creates a model from raw fields.
  // freezed copies this onto the generated class; without it the nested
  // entries would not be encoded.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory({required Map<String, ParkStatusEntryModel> entries}) =
      _ParkProgressModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$ParkProgressModelFromJson(json);

  /// Builds a model from domain [progress]. Cannot fail.
  factory fromDomain(ParkProgress progress) => ParkProgressModel(
    entries: {
      for (final MapEntry(:key, :value) in progress.entries.entries)
        key.value: ParkStatusEntryModel.fromDomain(value),
    },
  );

  /// The valid entries. An entry with an invalid id or status is left out,
  /// so one bad entry cannot hide the rest; [hasInvalidEntries] tells.
  ParkProgress toDomain() => ParkProgress(
    entries: {
      for (final MapEntry(:key, :value) in entries.entries)
        ...?_entry(key, value).toNullable(),
    },
  );

  /// Whether [toDomain] leaves any entry out.
  bool get hasInvalidEntries =>
      entries.entries.any((e) => _entry(e.key, e.value).isNone());

  static Option<Map<ParkId, ParkStatusEntry>> _entry(
    String id,
    ParkStatusEntryModel model,
  ) =>
      ParkId.create(id)
          .toOption()
          .flatMap((id) => model.toDomain().map((entry) => {id: entry}));
}

/// One stored status. Raw and unvalidated.
@freezed
abstract class ParkStatusEntryModel with _$ParkStatusEntryModel {
  /// Creates a model from raw fields.
  const factory({required String status, required DateTime updatedAt}) =
      _ParkStatusEntryModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$ParkStatusEntryModelFromJson(json);

  /// Builds a model from a domain [entry]. Cannot fail.
  factory fromDomain(ParkStatusEntry entry) => ParkStatusEntryModel(
    status: entry.status.wireName,
    updatedAt: entry.updatedAt.toUtc(),
  );

  /// The entry, or `None` when the status is unknown.
  Option<ParkStatusEntry> toDomain() => ParkStatus.fromWireName(status)
      .map((status) => ParkStatusEntry(status: status, updatedAt: updatedAt));
}
