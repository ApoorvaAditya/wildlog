import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'established_year.freezed.dart';

/// Always-valid year a park was established, from [min] (Yellowstone was
/// the first, in 1872) to [max].
@Freezed(copyWith: false)
abstract class EstablishedYear with _$EstablishedYear {
  const new _();

  const factory _internal(int value) = _EstablishedYear;

  /// Earliest year accepted.
  static const int min = 1872;

  /// Latest year accepted.
  static const int max = 2200;

  /// Validates [input].
  static Either<ValueFailure<int>, EstablishedYear> create(int input) =>
      switch (input) {
        < min => left(ValueFailure.belowMinimum(failedValue: input, min: min)),
        > max => left(ValueFailure.aboveMaximum(failedValue: input, max: max)),
        _ => right(EstablishedYear._internal(input)),
      };
}
