import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart' as get_x;
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:dio/dio.dart';
import 'package:dio_http_cache/dio_http_cache.dart';

/// 管理器
final _dioCacheManager = DioCacheManager(
  CacheConfig(
    defaultMaxAge: const Duration(hours: 1),
  ),
);

/// 拦截器
Interceptor get _dioCacheInterceptor =>
    _dioCacheManager.interceptor as Interceptor;

/// 缓存拦截器
class CacheInterceptor extends Interceptor {
  /// 构造
  CacheInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final _isSignRegistered = get_x.Get.isRegistered<SignController>();
    SignController? _signController;
    if (_isSignRegistered) {
      _signController = get_x.Get.find<SignController>();
    }
    // 若已登录，添加用户id缓存字段前缀
    if (_signController != null &&
        _signController.isSignIn &&
        _signController.userId != null &&
        options.extra[DIO_CACHE_KEY_PRIMARY_KEY] != null) {
      final _primaryKey = options.extra[DIO_CACHE_KEY_PRIMARY_KEY] as String;
      options.extra[DIO_CACHE_KEY_PRIMARY_KEY] =
          'user_${_signController.userId}_$_primaryKey';
    }
    _dioCacheInterceptor.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _dioCacheInterceptor.onResponse(response, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    _dioCacheInterceptor.onError(err, handler);
  }
}
