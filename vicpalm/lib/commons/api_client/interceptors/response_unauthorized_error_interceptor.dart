import 'package:dio/dio.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/errors/errors.dart';

/// 未登录认证异常拦截器
class ResponseUnauthorizedErrorInterceptor extends Interceptor {
  @override
  void onError(
    DioError err,
    ErrorInterceptorHandler handler,
  ) {
    if (err.response?.statusCode == 401 || err.response?.statusCode == 403) {
      handler.next(
        UnauthorizedError(
          requestOptions: err.requestOptions,
          response: err.response,
          type: err.type,
          error: err.error,
        ),
      );
      return;
    }
    handler.next(err);
  }
}
