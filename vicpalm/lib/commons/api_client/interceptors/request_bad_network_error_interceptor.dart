import 'package:dio/dio.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/errors/request_bad_network_error.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/network/network.dart';

/// 网络异常拦截器
class RequestBadNetworkErrorInterceptor extends Interceptor {
  /// 异常调用
  @override
  Future<void> onError(
    DioError error,
    ErrorInterceptorHandler handler,
  ) async {
    final isConnected = await Network().checkIsConnected();
    if (!isConnected) {
      handler.reject(
        RequestBadNetworkError(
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
