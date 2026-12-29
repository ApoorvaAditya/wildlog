import 'package:app_core/src/errors/value_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'http_url.freezed.dart';

/// An absolute `http` or `https` URL with a host.
///
/// Relative URLs, other schemes and unparsable strings cannot be
/// represented.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class HttpUrl with _$HttpUrl {
  const new _();

  const factory _internal(Uri uri) = _HttpUrl;

  /// Validates [input].
  static Either<ValueFailure<String>, HttpUrl> create(String input) {
    final uri = Uri.tryParse(input);
    final valid =
        uri != null &&
        uri.host.isNotEmpty &&
        (uri.isScheme('http') || uri.isScheme('https'));
    return valid
        ? right(HttpUrl._internal(uri))
        : left(ValueFailure.invalidFormat(failedValue: input));
  }

  @override
  String toString() => uri.toString();
}
