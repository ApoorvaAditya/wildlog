import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_id.freezed.dart';

/// Always-valid post identifier: a positive integer.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class PostId with _$PostId {
  const new _();

  const factory _internal(int value) = _PostId;

  /// Validates [input].
  static Either<ValueFailure<int>, PostId> create(int input) => input >= 1
      ? right(PostId._internal(input))
      : left(ValueFailure.belowMinimum(failedValue: input, min: 1));
}
