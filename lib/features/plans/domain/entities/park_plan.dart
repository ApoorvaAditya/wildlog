import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

part 'park_plan.freezed.dart';

/// What the user still wants to do at one park.
///
/// [updatedAt] is when it was last changed: sync keeps the latest edit.
@freezed
abstract class ParkPlan with _$ParkPlan {
  /// Creates a plan from already-validated parts.
  const factory({required VisitNotes text, required DateTime updatedAt}) =
      _ParkPlan;
}

/// Every plan the user made, at most one per park.
@freezed
abstract class ParkPlans with _$ParkPlans {
  /// Creates the plans.
  const factory({required Map<ParkId, ParkPlan> byPark}) = _ParkPlans;

  const new _();

  /// Nothing planned anywhere.
  static const ParkPlans empty = ParkPlans(byPark: {});

  /// The text of the plan for the park with [parkId], if there is one.
  Option<VisitNotes> textOf(ParkId parkId) =>
      Option.fromNullable(byPark[parkId]).map((plan) => plan.text);
}
