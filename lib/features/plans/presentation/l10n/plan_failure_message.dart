import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Localized description of each [PlanFailure].
extension PlanFailureMessage on PlanFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    PlanStorageFailure() => l10n.planErrorStorage,
    PlanCorrupted() => l10n.planErrorCorrupted,
  };
}
