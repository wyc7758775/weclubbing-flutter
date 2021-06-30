import 'package:dio/dio.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/errors/response_unauthorized_error.dart';

/// 未登录认证异常拦截器
class ResponseUnauthorizedErrorInterceptor extends Interceptor {
  @override
  void onError(
    DioError error,
    ErrorInterceptorHandler handler,
  ) {
    if (error.response?.statusCode == 401 ||
        error.response?.statusCode == 403) {
      handler.next(
        ResponseUnauthorizedError(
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
