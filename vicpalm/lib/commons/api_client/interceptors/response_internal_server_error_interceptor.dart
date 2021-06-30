import 'package:dio/dio.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/errors/response_internal_server_error.dart';

/// 服务器异常拦截器
class ResponseInternalServerErrorInterceptor extends Interceptor {
  @override
  void onError(
    DioError error,
    ErrorInterceptorHandler handler,
  ) {
    if (error.response?.statusCode != null &&
        error.response!.statusCode! >= 500 &&
        error.response!.statusCode! < 600) {
      handler.next(
        ResponseInternalServerError(
          requestOptions: error.requestOptions,
          response: error.response,
          type: error.type,
          error: error.error,
        ),
      );
      return;
    }
    handler.next(error);
  }
}
