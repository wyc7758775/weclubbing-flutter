import 'package:dio/dio.dart';

import 'package:weclubbing/commons/api_client/api_errors/unauthorized_api_error.dart';

/// 登录认证异常拦截器
class UnauthorizedInterceptor extends Interceptor {
  @override
  Future onError(
    DioError error,
    ErrorInterceptorHandler handler,
  ) async {
    if (error.response?.statusCode == 401 ||
        error.response?.statusCode == 403) {
      return UnauthorizedApiError();
    }
    return null;
  }
}
