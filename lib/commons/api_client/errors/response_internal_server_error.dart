import 'package:dio/dio.dart';

/// 服务器异常类
class ResponseInternalServerError extends DioError {
  /// 构造
  ResponseInternalServerError({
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
  final String errorMessage = 'response_internal_server_error';

  @override
  String toString() => errorMessage;
}
