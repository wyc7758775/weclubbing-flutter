import 'package:dio/dio.dart';

import 'package:military_training/commons/get_x/get_x.dart';
import 'package:military_training/constants/app_config.dart';
import 'package:military_training/routes/app/controllers/app_controller.dart';

/// 通用拦截器
class RequestCommonHeadersInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    final _isAppRegistered = Get.isRegistered<AppController>();
    AppController? _appController;
    if (_isAppRegistered) {
      _appController = Get.find<AppController>();
    }

    /// post 默认使用 application/x-www-form-urlencoded
    if (options.method.toLowerCase() == 'post') {
      options.headers['content-type'] = Headers.formUrlEncodedContentType;
    }

    /// 公共参数
    final Map<String, String> commonQueryParameters = {
      "_app": AppConfig.industry,
      "_client": AppConfig.client,
      "_platform": AppConfig.platform,
      "ssdid": _appController?.ssdid ?? '',
    };
    options.queryParameters.addAll(commonQueryParameters);
    handler.next(options);
  }
}
