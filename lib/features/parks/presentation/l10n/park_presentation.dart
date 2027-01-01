import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Localized label and colour of each [ParkStatus].
extension ParkStatusPresentation on ParkStatus {
  /// Localized name of this status.
  String label(AppLocalizations l10n) => switch (this) {
    ParkStatus.completed => l10n.parkStatusCompleted,
    ParkStatus.mostlyComplete => l10n.parkStatusMostlyComplete,
    ParkStatus.needToGoBack => l10n.parkStatusNeedToGoBack,
    ParkStatus.notVisited => l10n.parkStatusNotVisited,
  };

  /// A name short enough for a quarter of a phone's width.
  String shortLabel(AppLocalizations l10n) => switch (this) {
    ParkStatus.completed => l10n.parkStatusCompleted,
    ParkStatus.mostlyComplete => l10n.parkStatusMostlyCompleteShort,
    ParkStatus.needToGoBack => l10n.parkStatusNeedToGoBackShort,
    ParkStatus.notVisited => l10n.parkStatusNotVisited,
  };

  /// The colour of this status's mark. Completed and mostly complete share
  /// blaze and differ by shape (see `StatusMark`).
  Color color(ColorScheme scheme) => switch (this) {
    ParkStatus.completed || ParkStatus.mostlyComplete => scheme.primary,
    ParkStatus.needToGoBack => scheme.secondary,
    ParkStatus.notVisited => scheme.onSurfaceVariant,
  };
}

/// Localized description of each [ParkFailure].
extension ParkFailureMessage on ParkFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    ParkCatalogUnavailable() => l10n.parkErrorCatalogUnavailable,
    ParkCatalogCorrupted() => l10n.parkErrorCatalogCorrupted,
    ParkStorageFailure() => l10n.parkErrorStorage,
    ParkCorruptedProgress() => l10n.parkErrorCorruptedProgress,
  };
}
