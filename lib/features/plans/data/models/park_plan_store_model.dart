import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

part 'park_plan_store_model.freezed.dart';
part 'park_plan_store_model.g.dart';

/// The stored plans: park id to `{"text": ..., "updatedAt": ...}`.
///
/// The entries stay raw, so that one bad entry neither hides the others nor
/// is lost when another park's plan is saved.
@freezed
abstract class ParkPlanStoreModel with _$ParkPlanStoreModel {
  /// Creates a model from raw fields.
  const factory({required Map<String, Object?> plans}) = _ParkPlanStoreModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$ParkPlanStoreModelFromJson(json);

  /// Nothing stored.
  static const ParkPlanStoreModel empty = ParkPlanStoreModel(plans: {});

  /// These entries with the one of [parkId] set to [plan], or removed when
  /// there is none.
  ParkPlanStoreModel withPlan(ParkId parkId, Option<ParkPlan> plan) {
    final others = {...plans}..remove(parkId.value);
    return ParkPlanStoreModel(
      plans: plan.match(
        () => others,
        (plan) => {
          ...others,
          parkId.value: {
            'text': plan.text.value,
            'updatedAt': plan.updatedAt.toUtc().toIso8601String(),
          },
        },
      ),
    );
  }

  /// The valid plans. An entry that is not valid is left out;
  /// [invalidCount] says how many.
  ParkPlans toDomain() => ParkPlans(
    byPark: {
      for (final MapEntry(:key, :value) in plans.entries)
        ...?ParkId.create(key)
            .toOption()
            .flatMap((id) => _plan(value).map((plan) => {id: plan}))
            .toNullable(),
    },
  );

  /// How many stored entries [toDomain] leaves out.
  int get invalidCount => plans.length - toDomain().byPark.length;

  static Option<ParkPlan> _plan(Object? entry) => switch (entry) {
    {'text': final String text, 'updatedAt': final String updatedAt} =>
      VisitNotes.create(text).toOption().flatMap(
        (text) =>
            Option.fromNullable(DateTime.tryParse(updatedAt))
                .map((at) => ParkPlan(text: text, updatedAt: at.toUtc())),
      ),
    _ => const None(),
  };
}
