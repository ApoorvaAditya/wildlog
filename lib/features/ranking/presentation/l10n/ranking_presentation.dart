import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Localized description of each [RankingFailure].
extension RankingFailureMessage on RankingFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    RankingStorageFailure() => l10n.rankingErrorStorage,
    RankingCorrupted() => l10n.rankingErrorCorrupted,
  };
}
