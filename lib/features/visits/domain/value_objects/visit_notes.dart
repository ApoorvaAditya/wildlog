import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'visit_notes.freezed.dart';

/// Free-form notes on a visit or an activity, and the text of a park's plan.
///
/// Always valid: trimmed, 1 to [maxLength] characters.
@Freezed(copyWith: false)
abstract class VisitNotes with _$VisitNotes {
  const new _();

  const factory _internal(String value) = _VisitNotes;

  /// Longest text accepted.
  static const int maxLength = 10000;

  /// Validates [input], trimming surrounding whitespace. A failure carries
  /// the trimmed length.
  static Either<ValueFailure<int>, VisitNotes> create(String input) {
    final trimmed = input.trim();
    return switch (trimmed.length) {
      0 => left(const ValueFailure.belowMinimum(failedValue: 0, min: 1)),
      final length when length > maxLength => left(
        ValueFailure.aboveMaximum(failedValue: length, max: maxLength),
      ),
      _ => right(VisitNotes._internal(trimmed)),
    };
  }
}
