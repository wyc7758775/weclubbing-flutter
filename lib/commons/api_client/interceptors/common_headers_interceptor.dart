import 'dart:async';

import 'package:dio/dio.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/constants/app_config.dart';
import 'package:weclubbing/routes/app/controllers/app_controller.dart';

/// 通用拦截器
class CommonHeadersInterceptor extends Interceptor {
  @override
  Future<RequestOptions> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    /// app 控制器
    final _appController = Get.find<AppController>();

    /// post 默认使用 application/x-www-form-urlencoded
    if (options.method.toLowerCase() == 'post') {
      options.headers['content-type'] = Headers.formUrlEncodedContentType;
    }

    /// 公共参数
    final Map<String, String> commonQueryParameters = {
      "_app": AppConfig.industry,
      "_client": AppConfig.client,
      "_platform": AppConfig.platform,
      "ssdid": _appController.ssdid.value ?? "",
    };
    options.queryParameters.addAll(commonQueryParameters);
    return options;
  }
}
