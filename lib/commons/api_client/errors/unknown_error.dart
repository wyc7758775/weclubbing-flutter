import 'package:dio/dio.dart';

/// 未知异常类
class UnknownError extends DioError {
  /// 构造
  UnknownError({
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
  final String errorMessage = 'unknown_error';

  @override
  String toString() => errorMessage;
}
