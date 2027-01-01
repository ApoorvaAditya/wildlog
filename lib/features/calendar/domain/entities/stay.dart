import 'package:app_core/app_core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';

part 'stay.freezed.dart';

/// Days without a break in one park, from one visit or from several that
/// overlap or follow on each other.
@Freezed(copyWith: false)
abstract class Stay with _$Stay {
  /// Days [first] to [last], both in [park].
  const factory of({
    required Park park,
    required CalendarDate first,
    required CalendarDate last,
  }) = _Stay;
}
