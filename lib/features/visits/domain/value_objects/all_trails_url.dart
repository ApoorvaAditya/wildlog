import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'all_trails_url.freezed.dart';

/// Always-valid link to an AllTrails page (a trail or a recording):
/// `https` on `alltrails.com` or one of its subdomains.
@Freezed(copyWith: false)
abstract class AllTrailsUrl with _$AllTrailsUrl {
  const new _();

  const factory _internal(Uri uri) = _AllTrailsUrl;

  /// Validates [input]: an `https` link on one of the hosts above.
  static Either<ValueFailure<String>, AllTrailsUrl> create(String input) {
    final uri = Uri.tryParse(input.trim());
    return uri != null &&
            uri.isScheme('https') &&
            (uri.host == 'alltrails.com' || uri.host.endsWith('.alltrails.com'))
        ? right(AllTrailsUrl._internal(uri))
        : left(ValueFailure.invalidFormat(failedValue: input));
  }

  @override
  String toString() => uri.toString();
}
