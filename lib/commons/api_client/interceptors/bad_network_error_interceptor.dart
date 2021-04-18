import 'package:dio/dio.dart';

import 'package:weclubbing/commons/api_client/api_errors/bad_network_api_error.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/network/network_info.dart';

/// 网络异常拦截器
class BadNetworkErrorInterceptor extends Interceptor {
  /// 网络详情实例
  final NetworkInfo _networkInfo = Get.find<NetworkInfo>();

  /// 异常调用
  @override
  Future onError(
    DioError error,
    ErrorInterceptorHandler handler,
  ) async {
    if (error.response == null && !await _networkInfo.isConnected) {
      return BadNetworkApiError();
    }
    return null;
  }
}
