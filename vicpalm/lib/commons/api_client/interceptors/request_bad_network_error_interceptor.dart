import 'package:dio/dio.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/errors/request_bad_network_error.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/network/network.dart';

/// 网络异常拦截器
class RequestBadNetworkErrorInterceptor extends Interceptor {
  /// 网络详情实例
  final Network _networkInfo = Get.find<Network>();

  /// 异常调用
  @override
  void onError(
    DioError error,
    ErrorInterceptorHandler handler,
  ) {
    final isConnected = _networkInfo.isConnected;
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
