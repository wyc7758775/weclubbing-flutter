import 'package:dio/dio.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart' show Trans;

/// 网络异常类，无网络
class ApiClientError extends DioError {
  /// 构造
  ApiClientError({
    RequestOptions? requestOptions,
    Response? response,
    DioErrorType type = DioErrorType.other,
    dynamic error,
    String? errorCode,
    String? errorMessage,
  })  : errorCode = 'api_client_error',
        errorMessage = 'api_client_error'.tr,
        super(
          requestOptions: requestOptions ?? RequestOptions(path: ''),
          response: response,
          type: type,
          error: error,
        );

  /// 错误消息
  final String errorCode;

  /// 错误消息
  final String errorMessage;

  @override
  String toString() => 'errorCode: $errorCode, errorMessage: $errorMessage';
}

/// 网络异常类，无网络
class BadNetworkError extends ApiClientError {
  /// 构造
  BadNetworkError({
    RequestOptions? requestOptions,
    Response? response,
    DioErrorType type = DioErrorType.other,
    dynamic error,
  }) : super(
          requestOptions: requestOptions ?? RequestOptions(path: ''),
          response: response,
          type: type,
          error: error,
          errorCode: 'bad_network_error',
          errorMessage: 'bad_network_error'.tr,
        );
}

/// 服务异常类，服务器异常
class InternalServerError extends ApiClientError {
  /// 构造
  InternalServerError({
    RequestOptions? requestOptions,
    Response? response,
    DioErrorType type = DioErrorType.other,
    dynamic error,
  }) : super(
          requestOptions: requestOptions ?? RequestOptions(path: ''),
          response: response,
          type: type,
          error: error,
          errorCode: 'internal_server_error',
          errorMessage: 'internal_server_error'.tr,
        );

  @override
  String toString() => 'errorCode: $errorCode, errorMessage: $errorMessage';
}

/// 登录认证异常类，未登录
class UnauthorizedError extends ApiClientError {
  /// 构造
  UnauthorizedError({
    RequestOptions? requestOptions,
    Response? response,
    DioErrorType type = DioErrorType.other,
    dynamic error,
  }) : super(
          requestOptions: requestOptions ?? RequestOptions(path: ''),
          response: response,
          type: type,
          error: error,
          errorCode: 'unauthorized_error',
          errorMessage: 'unauthorized_error'.tr,
        );

  @override
  String toString() => 'errorCode: $errorCode, errorMessage: $errorMessage';
}

/// 数据解析异常类，json解析异常
class JsonDecodeError extends ApiClientError {
  /// 构造
  JsonDecodeError({
    RequestOptions? requestOptions,
    Response? response,
    DioErrorType type = DioErrorType.other,
    dynamic error,
  }) : super(
          requestOptions: requestOptions ?? RequestOptions(path: ''),
          response: response,
          type: type,
          error: error,
          errorCode: 'json_decode_error',
          errorMessage: 'json_decode_error'.tr,
        );
}

/// 未知异常类，其它异常
class UnknownError extends ApiClientError {
  /// 构造
  UnknownError({
    RequestOptions? requestOptions,
    Response? response,
    DioErrorType type = DioErrorType.other,
    dynamic error,
  }) : super(
          requestOptions: requestOptions ?? RequestOptions(path: ''),
          response: response,
          type: type,
          error: error,
          errorCode: 'unknown_error',
          errorMessage: 'unknown_error'.tr,
        );
}
