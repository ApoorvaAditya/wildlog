import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:template/infrastructure/network/guard_network.dart';

ClientErrorStatus _client(int code) =>
    ClientErrorStatus.fromCode(code).getOrElse(() => fail('not 4xx: $code'));

ServerErrorStatus _server(int code) =>
    ServerErrorStatus.fromCode(code).getOrElse(() => fail('not 5xx: $code'));

void main() {
  final options = RequestOptions(path: '/x');

  DioException dioError(DioExceptionType type, {int? status}) => DioException(
    requestOptions: options,
    type: type,
    response: status == null
        ? null
        : Response<void>(requestOptions: options, statusCode: status),
  );

  group('guardNetwork', () {
    test('returns the value on success', () async {
      expect(
        await guardNetwork(() async => 42),
        right<NetworkFailure, int>(42),
      );
    });

    test('maps FormatException and TypeError to badResponse', () async {
      expect(
        await guardNetwork<int>(() async => throw const FormatException()),
        left<NetworkFailure, int>(const NetworkFailure.badResponse()),
      );
      expect(
        await guardNetwork<int>(() async => (null as dynamic) as int),
        left<NetworkFailure, int>(const NetworkFailure.badResponse()),
      );
    });

    test('maps a Dio error through its type', () async {
      expect(
        await guardNetwork<int>(
          () async => throw dioError(DioExceptionType.connectionTimeout),
        ),
        left<NetworkFailure, int>(const NetworkFailure.timeout()),
      );
    });

    test('maps anything else to unexpected', () async {
      expect(
        await guardNetwork<int>(() async => throw StateError('x')),
        left<NetworkFailure, int>(const NetworkFailure.unexpected()),
      );
    });
  });

  group('networkFailureFromDio', () {
    final cases = <DioException, NetworkFailure>{
      dioError(DioExceptionType.connectionTimeout):
          const NetworkFailure.timeout(),
      dioError(DioExceptionType.sendTimeout): const NetworkFailure.timeout(),
      dioError(DioExceptionType.receiveTimeout): const NetworkFailure.timeout(),
      dioError(DioExceptionType.connectionError):
          const NetworkFailure.noConnection(),
      dioError(DioExceptionType.cancel): const NetworkFailure.cancelled(),
      dioError(DioExceptionType.badCertificate):
          const NetworkFailure.badCertificate(),
      dioError(DioExceptionType.transformTimeout):
          const NetworkFailure.badResponse(),
      dioError(DioExceptionType.unknown): const NetworkFailure.unexpected(),
      dioError(DioExceptionType.badResponse, status: 401):
          const NetworkFailure.unauthorized(),
      dioError(DioExceptionType.badResponse, status: 403):
          const NetworkFailure.forbidden(),
      dioError(DioExceptionType.badResponse, status: 404):
          const NetworkFailure.notFound(),
      dioError(DioExceptionType.badResponse, status: 422):
          NetworkFailure.clientError(_client(422)),
      dioError(DioExceptionType.badResponse, status: 503):
          NetworkFailure.serverError(_server(503)),
      dioError(DioExceptionType.badResponse):
          const NetworkFailure.badResponse(),
      dioError(DioExceptionType.badResponse, status: 304):
          const NetworkFailure.badResponse(),
      dioError(DioExceptionType.badResponse, status: 700):
          const NetworkFailure.badResponse(),
    };

    for (final MapEntry(key: error, value: expected) in cases.entries) {
      test('${error.type.name} ${error.response?.statusCode ?? ''}', () {
        expect(networkFailureFromDio(error), expected);
      });
    }
  });
}
