import 'package:dio/dio.dart';

import 'package:weclubbing/commons/api_client/api_errors/internal_server_api_error.dart';

/// 网络错误异常拦截器
class InternalServerErrorInterceptor extends Interceptor {
  @override
  Future onError(
    DioError error,
    ErrorInterceptorHandler handler,
  ) async {
    if (error.response != null) {
      if (error.response!.statusCode! >= 500 &&
          error.response!.statusCode! < 600) {
        return InternalServerApiError();
      }
    }
    return null;
  }
}
