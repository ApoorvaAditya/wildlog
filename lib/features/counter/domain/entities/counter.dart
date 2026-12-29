import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/features/counter/domain/value_objects/counter_id.dart';
import 'package:template/features/counter/domain/value_objects/counter_value.dart';

part 'counter.freezed.dart';

/// A counter. Holds a [CounterId] and a [CounterValue], never raw
/// primitives, so it is always valid.
@freezed
abstract class Counter with _$Counter {
  /// Creates a counter from already-validated parts.
  const factory({required CounterId id, required CounterValue value}) =
      _Counter;

  /// The counter used before anything has been saved.
  factory initial() =>
      const Counter(id: CounterId.primary, value: CounterValue.zero);
}
