import 'package:app_core/app_core.dart';
import 'package:app_url/src/launch_failure.dart';
import 'package:app_url/src/launch_targets.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Opens links outside the app. Never throws: a link that cannot be opened
/// is a `LaunchFailure`.
abstract interface class UrlService {
  /// Opens [url] (always `http` or `https`; other schemes such as
  /// `javascript:` or `file:` cannot be passed).
  Future<Either<LaunchFailure, Unit>> openWebLink(
    HttpUrl url, {
    LinkMode mode = LinkMode.externalApp,
  });

  /// Opens the mail composer addressed to [to], optionally filled in.
  @useResult
  Future<Either<LaunchFailure, Unit>> composeEmail(
    EmailAddress to, {
    Option<EmailText> subject = const None(),
    Option<EmailText> body = const None(),
  });

  /// Opens the dialer with [number] ready to call.
  @useResult
  Future<Either<LaunchFailure, Unit>> call(PhoneNumber number);
}
