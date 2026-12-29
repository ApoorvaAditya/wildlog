import 'package:app_core/app_core.dart';
import 'package:template/l10n/l10n.dart';

/// Localized, user-facing text for every [NetworkFailure].
///
/// Feature failure messages delegate here for their `network` case so every
/// screen reports network problems the same way.
extension NetworkFailureMessage on NetworkFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    NetworkNoConnection() => l10n.networkErrorNoConnection,
    NetworkTimeout() => l10n.networkErrorTimeout,
    NetworkUnauthorized() => l10n.networkErrorUnauthorized,
    NetworkForbidden() => l10n.networkErrorForbidden,
    NetworkNotFound() => l10n.networkErrorNotFound,
    NetworkClientError() => l10n.networkErrorRequestRejected,
    NetworkServerError() => l10n.networkErrorServer,
    NetworkBadResponse() => l10n.networkErrorBadResponse,
    NetworkCancelled() => l10n.networkErrorCancelled,
    NetworkBadCertificate() => l10n.networkErrorBadCertificate,
    NetworkUnexpected() => l10n.networkErrorUnexpected,
  };
}
