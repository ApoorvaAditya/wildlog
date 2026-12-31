import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Localized description of each [VisitFailure].
extension VisitFailureMessage on VisitFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    VisitStorageFailure() => l10n.visitErrorStorage,
    VisitCorruptedData() => l10n.visitErrorCorrupted,
    VisitNotFound() => l10n.visitNotFound,
  };
}
