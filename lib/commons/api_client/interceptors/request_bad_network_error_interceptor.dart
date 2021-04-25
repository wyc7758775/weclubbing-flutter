import 'package:dio/dio.dart';

import 'package:weclubbing/commons/api_client/errors/request_bad_network_error.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/network/network_info.dart';

/// 网络异常拦截器
class RequestBadNetworkErrorInterceptor extends Interceptor {
  /// 网络详情实例
  final NetworkInfo _networkInfo = Get.find<NetworkInfo>();

  /// 异常调用
  @override
  Future<void> onError(
    DioError error,
    ErrorInterceptorHandler handler,
  ) async {
    final isConnected = await _networkInfo.isConnected;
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
