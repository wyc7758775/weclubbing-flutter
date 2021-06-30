import 'package:dio/dio.dart';

/// 网络异常错误
class RequestBadNetworkError extends DioError {
  /// 构造
  RequestBadNetworkError({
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
  final String errorMessage = 'request_bad_network_Error';

  @override
  String toString() => errorMessage;
}
