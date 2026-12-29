import 'package:app_core/app_core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'counter_failure.freezed.dart';

/// Every way a counter operation can fail.
///
/// Sealed, so `switch` over it is exhaustive: adding a variant is a compile
/// error everywhere it is not handled yet.
@freezed
sealed class CounterFailure with _$CounterFailure {
  /// Local storage could not be read or written.
  const factory storage() = CounterStorageFailure;

  /// Stored data exists but cannot be turned into a valid counter.
  const factory corruptedData() = CounterCorruptedDataFailure;

  /// The requested change would produce an invalid counter value.
  const factory invalidValue(ValueFailure<int> valueFailure) =
      CounterInvalidValueFailure;
}
