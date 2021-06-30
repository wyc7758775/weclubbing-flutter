import 'package:dio/dio.dart';

/// 服务器异常类
class ResponseDataError extends DioError {
  /// 构造
  ResponseDataError({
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
  final String errorMessage = 'response_data_error';

  @override
  String toString() => errorMessage;
}
