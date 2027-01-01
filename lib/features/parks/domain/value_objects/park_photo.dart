import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'park_photo.freezed.dart';

/// What the park data says about the bundled picture of a park: who took it
/// and what it shows. Both are trimmed and never empty, so a picture is
/// never shown without its credit or its words for screen readers. The file
/// itself is found by the park's id (ADR 26).
///
/// [isTopDark] says what the status bar icons stand on.
@Freezed(copyWith: false)
abstract class ParkPhoto with _$ParkPhoto {
  const new _();

  const factory _internal({
    required String credit,
    required String alt,
    required bool isTopDark,
  }) = _ParkPhoto;

  /// Longest credit or description of the picture accepted.
  static const int maxLength = 500;

  /// Validates [credit] and [alt], trimming surrounding whitespace. A failure
  /// carries the trimmed length of the first that is wrong.
  static Either<ValueFailure<int>, ParkPhoto> create({
    required String credit,
    required String alt,
    bool isTopDark = false,
  }) => _text(credit).flatMap(
    (credit) => _text(alt).map(
      (alt) =>
          ParkPhoto._internal(credit: credit, alt: alt, isTopDark: isTopDark),
    ),
  );

  static Either<ValueFailure<int>, String> _text(String input) {
    final trimmed = input.trim();
    return switch (trimmed.length) {
      0 => left(const ValueFailure.belowMinimum(failedValue: 0, min: 1)),
      final length when length > maxLength => left(
        ValueFailure.aboveMaximum(failedValue: length, max: maxLength),
      ),
      _ => right(trimmed),
    };
  }
}
