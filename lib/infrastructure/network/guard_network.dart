import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

/// Runs [request] and turns every possible error into a [NetworkFailure].
///
/// Use it in repository implementations around Retrofit/Dio calls:
///
/// ```dart
/// final result = await guardNetwork(() => _api.fetchProfile());
/// return result.mapLeft(ProfileFailure.network);
/// ```
///
/// Never throws.
Future<Either<NetworkFailure, T>> guardNetwork<T>(
  Future<T> Function() request,
) async {
  try {
    return right(await request());
  } on DioException catch (error) {
    return left(networkFailureFromDio(error));
  } on FormatException {
    return left(const NetworkFailure.badResponse());
    // A JSON field with an unexpected type surfaces as a TypeError while a
    // model decodes; that is a bad response, not an unknown failure.
    // ignore: avoid_catching_errors
  } on TypeError {
    return left(const NetworkFailure.badResponse());
  } on Object {
    return left(const NetworkFailure.unexpected());
  }
}

/// Maps a [DioException] to the matching [NetworkFailure].
NetworkFailure networkFailureFromDio(DioException error) =>
    switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => const NetworkFailure.timeout(),
      DioExceptionType.connectionError => const NetworkFailure.noConnection(),
      DioExceptionType.cancel => const NetworkFailure.cancelled(),
      DioExceptionType.badCertificate => const NetworkFailure.badCertificate(),
      DioExceptionType.transformTimeout => const NetworkFailure.badResponse(),
      DioExceptionType.badResponse => _fromStatus(error.response?.statusCode),
      DioExceptionType.unknown => const NetworkFailure.unexpected(),
    };

NetworkFailure _fromStatus(int? status) => switch (status) {
  401 => const NetworkFailure.unauthorized(),
  403 => const NetworkFailure.forbidden(),
  404 => const NetworkFailure.notFound(),
  final int code => ClientErrorStatus.fromCode(code).match(
    () => ServerErrorStatus.fromCode(code).match(
      // 1xx/2xx/3xx reported as an error, or a code outside 100-599.
      () => const NetworkFailure.badResponse(),
      NetworkFailure.serverError,
    ),
    NetworkFailure.clientError,
  ),
  null => const NetworkFailure.badResponse(),
};
