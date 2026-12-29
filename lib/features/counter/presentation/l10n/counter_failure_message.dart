import 'package:app_core/app_core.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/l10n/l10n.dart';

/// Maps domain failures to user-facing, localized text.
///
/// The domain never contains display strings; translation happens here, in
/// the presentation layer, with exhaustive `switch`es.
extension CounterFailureMessage on CounterFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    CounterStorageFailure() => l10n.counterErrorStorage,
    CounterCorruptedDataFailure() => l10n.counterErrorCorruptedData,
    CounterInvalidValueFailure(:final valueFailure) => switch (valueFailure) {
      BelowMinimum(:final min) => l10n.counterErrorBelowMinimum(min),
      AboveMaximum(:final max) => l10n.counterErrorAboveMaximum(max),
      // Counter values are ints; a format failure means bad stored data.
      InvalidFormat() => l10n.counterErrorCorruptedData,
    },
  };
}
