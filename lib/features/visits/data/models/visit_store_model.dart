import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/visits/data/models/visit_model.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';

part 'visit_store_model.freezed.dart';
part 'visit_store_model.g.dart';

/// Every stored visit, by id.
@freezed
abstract class VisitStoreModel with _$VisitStoreModel {
  /// Creates a model from raw fields.
  // freezed copies this onto the generated class.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory({required Map<String, VisitModel> visits}) = _VisitStoreModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$VisitStoreModelFromJson(json);

  /// Nothing stored.
  static const VisitStoreModel empty = VisitStoreModel(visits: {});

  /// The valid visits, newest first. An invalid one is left out, so one bad
  /// entry cannot hide the rest; [invalidCount] says how many.
  List<Visit> toDomain() =>
      [for (final model in visits.values) ?model.toDomain().toNullable()]
        ..sort(newestFirst);

  /// How many stored visits [toDomain] leaves out.
  int get invalidCount =>
      visits.values.where((m) => m.toDomain().isNone()).length;

  /// Orders visits newest first: by first day, then by when they were saved.
  static int newestFirst(Visit a, Visit b) {
    final byDay = b.dates.first.compareTo(a.dates.first);
    return byDay != 0 ? byDay : b.updatedAt.compareTo(a.updatedAt);
  }
}
