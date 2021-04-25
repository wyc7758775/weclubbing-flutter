import 'package:dio/dio.dart';

/// 登录认证异常类
class ResponseUnauthorizedError extends DioError {
  /// 构造
  ResponseUnauthorizedError({
    required RequestOptions requestOptions,
    Response? response,
    DioErrorType type = DioErrorType.other,
    dynamic? error,
  }) : super(
          requestOptions: requestOptions,
          response: response,
          type: type,
          error: error,
        );

  /// 错误消息
  final String errorMessage = 'response_unauthorized_error';

  @override
  String toString() => errorMessage;
}
