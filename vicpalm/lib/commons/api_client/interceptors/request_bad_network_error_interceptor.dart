import 'package:dio/dio.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/errors/errors.dart';
import 'package:com_weclubbing_vicpalm/commons/network/network.dart';

/// 网络异常拦截器
class RequestBadNetworkErrorInterceptor extends Interceptor {
  /// 异常调用
  @override
  Future<void> onError(
    DioError err,
    ErrorInterceptorHandler handler,
  ) async {
    final isConnected = await Network().checkIsConnected();
    if (!isConnected) {
      handler.reject(
        BadNetworkError(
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
