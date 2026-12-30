import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'visit_rating.freezed.dart';

/// Always-valid rating of a visit, [min] to [max] stars.
@Freezed(copyWith: false)
abstract class VisitRating with _$VisitRating {
  const new _();

  const factory _internal(int value) = _VisitRating;

  /// Fewest stars.
  static const int min = 1;

  /// Most stars.
  static const int max = 5;

  /// Validates [input].
  static Either<ValueFailure<int>, VisitRating> create(int input) =>
      switch (input) {
        < min => left(ValueFailure.belowMinimum(failedValue: input, min: min)),
        > max => left(ValueFailure.aboveMaximum(failedValue: input, max: max)),
        _ => right(VisitRating._internal(input)),
      };
}
