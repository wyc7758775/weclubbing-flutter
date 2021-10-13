import 'package:dio/dio.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/errors/errors.dart';

/// 服务器异常拦截器
class ResponseInternalServerErrorInterceptor extends Interceptor {
  @override
  void onError(
    DioError err,
    ErrorInterceptorHandler handler,
  ) {
    if (err.response?.statusCode != null &&
        err.response!.statusCode! >= 500 &&
        err.response!.statusCode! < 600) {
      handler.next(
        InternalServerError(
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
