import 'package:com_weclubbing_vicpalm/commons/api_client/errors/errors.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/log_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/request_authorized_common_options_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/request_bad_network_error_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/request_common_headers_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/response_internal_server_error_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/response_unauthorized_error_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/transformer/isolate_transformer.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart' show Trans;
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:dio/adapter.dart';
import 'package:dio/dio.dart' hide LogInterceptor;
import 'package:dio/native_imp.dart';
import 'package:dio_http_cache/dio_http_cache.dart';
import 'package:get/get.dart' as get_x;
import 'package:random_string/random_string.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// api 客户端 dio
class ApiClient extends DioForNative {
  /// 单例
  static ApiClient? _singleton;

  /// 请求任务栈
  static final List<String> _requestList = [];

  /// 单例
  factory ApiClient({BaseOptions? options}) {
    if (options != null) {
      return ApiClient._(baseOptions: options);
    }
    _singleton ??= ApiClient._();
    return _singleton!;
  }

  /// 构造
  ApiClient._({BaseOptions? baseOptions}) {
    /// 初始化适配器
    httpClientAdapter = DefaultHttpClientAdapter();

    /// 设置适配器
    transformer = IsolateTransformer();

    /// 初始化参数
    options = BaseOptions();

    /// 设置基础 url
    options.baseUrl = Env().data.apiBaseUrl;

    /// 设置连接失效时间
    options.connectTimeout = const Duration(seconds: 10).inMilliseconds;

    /// 设置返回失效时间
    options.receiveTimeout = const Duration(seconds: 10).inMilliseconds;

    if (baseOptions != null) {
      options = options.copyWith(
        method: baseOptions.method,
        baseUrl: baseOptions.baseUrl,
        queryParameters: baseOptions.queryParameters,
        connectTimeout: baseOptions.connectTimeout,
        receiveTimeout: baseOptions.receiveTimeout,
        sendTimeout: baseOptions.sendTimeout,
        extra: baseOptions.extra,
        headers: baseOptions.headers,
        responseType: baseOptions.responseType,
        contentType: baseOptions.contentType,
        validateStatus: baseOptions.validateStatus,
        receiveDataWhenStatusError: baseOptions.receiveDataWhenStatusError,
        followRedirects: baseOptions.followRedirects,
        maxRedirects: baseOptions.maxRedirects,
        requestEncoder: baseOptions.requestEncoder,
        responseDecoder: baseOptions.responseDecoder,
        listFormat: baseOptions.listFormat,
        setRequestContentTypeWhenNoPayload:
            baseOptions.setRequestContentTypeWhenNoPayload,
      );
    }

    /// 设置 request 拦截器(请注意顺序)
    interceptors.add(RequestCommonHeadersInterceptor());
    interceptors.add(RequestAuthorizedCommonOptionsInterceptor());
    interceptors.add(RequestBadNetworkErrorInterceptor());

    /// 网络请求缓存
    interceptors.add(
      DioCacheManager(
        CacheConfig(
          baseUrl: options.baseUrl,
          defaultMaxAge: const Duration(hours: 1),
        ),
      ).interceptor as Interceptor,
    );

    /// 设置 response 拦截器(请注意顺序)
    interceptors.add(ResponseInternalServerErrorInterceptor());
    interceptors.add(ResponseUnauthorizedErrorInterceptor());

    /// 开发模式下，设置打印拦截器
    if (Env().data.debugApiClient) {
      interceptors.add(LogInterceptor());
    }
  }

  /// get 请求
  Future<ApiClientResult<T>> getResult<T>({
    required String path,
    Map<String, dynamic>? query,
    dynamic body,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    Function? onSuccess,
    Function? onError,
    bool showLoading = false,
    bool showErrorToast = false,
  }) async {
    return _request<T>(
      path: path,
      body: body,
      query: query,
      options: (options ?? Options()).copyWith(method: 'GET'),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      showLoading: showLoading,
      showErrorToast: showErrorToast,
    );
  }

  /// post 请求
  Future<ApiClientResult<T>> postResult<T>({
    required String path,
    Map<String, dynamic>? query,
    dynamic body,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    Function? onSuccess,
    Function? onError,
    bool showLoading = false,
    bool showErrorToast = false,
  }) async {
    return _request<T>(
      path: path,
      body: body,
      query: query,
      options: (options ?? Options()).copyWith(method: 'POST'),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      showLoading: showLoading,
      showErrorToast: showErrorToast,
    );
  }

  /// 请求
  Future<ApiClientResult<T>> _request<T>({
    required String path,
    Map<String, dynamic>? query,
    dynamic body,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    Function? onSuccess,
    Function? onError,
    bool showLoading = false,
    bool showErrorToast = false,
  }) async {
    // 任务 id
    String _requestId = randomString(8);
    final _extra = <String, dynamic>{};
    _extra['requestId'] = _requestId;

    if (options?.extra != null) {
      _extra.addAll(options!.extra!);
    }

    // 是否显示loading
    if (showLoading) {
      ApiClient._requestList.add(_requestId);
      _showLoading();
    }

    // 清空无效参数
    if (query != null) {
      query.removeWhere((key, dynamic value) => value == null || value == '');
    }

    try {
      final _response = await request<dynamic>(
        path,
        data: body,
        queryParameters: query,
        options: (options ?? Options()).copyWith(extra: _extra),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      _clearRequest(_response.requestOptions.extra['requestId'].toString());
      _hideLoading();
      final _result = _responseSuccessHandler<T>(_response);
      if (_result.success) {
        onSuccess?.call();
      } else {
        onError?.call();
        _showErrorToast(
          text: _result.message ?? 'response_error'.tr,
          showErrorToast: showErrorToast,
        );
      }
      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'ApiClient request error',
        error: error,
        stackTrace: stackTrace,
      );
      _clearRequest(_requestId);
      _hideLoading();
      onError?.call();
      final _result = _responseDioErrorHandler<T>(error);
      _showErrorToast(
        text: _result.message ?? 'response_error'.tr,
        showErrorToast: showErrorToast,
      );
      return _result;
    }
  }

  // 清除任务
  void _clearRequest(String requestId) {
    if (ApiClient._requestList.contains(requestId)) {
      ApiClient._requestList.remove(requestId);
    }
  }

  /// dio 结果处理
  ApiClientResult<T> _responseSuccessHandler<T>(Response<dynamic> res) {
    if (res.data is DioError) {
      return _responseDioErrorHandler(res.data as DioError);
    }
    try {
      return ApiClientResult<T>.fromJson(res.data as Map<String, dynamic>?);
    } catch (error, stackTrace) {
      Logger().debug(
        'ApiClientResult parse error',
        error: error,
        stackTrace: stackTrace,
      );
      return _responseDioErrorHandler(JsonDecodeError());
    }
  }

  /// dio 异常处理
  ApiClientResult<T> _responseDioErrorHandler<T>(dynamic err) {
    final _result = ApiClientResult<T>();
    String? _errorCode;
    String? _errorMessage;
    switch (err) {
      case BadNetworkError:
      case InternalServerError:
      case UnauthorizedError:
      case JsonDecodeError:
      case UnknownError:
        final _err = err as ApiClientError;
        _errorCode = _err.errorCode;
        _errorMessage = _err.errorMessage;
    }
    final _err = err as DioError;
    switch (_err.type) {
      case DioErrorType.connectTimeout:
        _errorCode = 'connect_timeout_error';
        _errorMessage = 'connect_timeout_error'.tr;
        break;
      case DioErrorType.sendTimeout:
        _errorCode = 'send_timeout_error';
        _errorMessage = 'send_timeout_error'.tr;
        break;
      case DioErrorType.receiveTimeout:
        _errorCode = 'receive_timeout_error';
        _errorMessage = 'receive_timeout_error'.tr;
        break;
      case DioErrorType.response:
        _errorCode = 'response_error';
        _errorMessage = 'response_error'.tr;
        break;
      case DioErrorType.cancel:
        _errorCode = 'cancel_error';
        _errorMessage = 'cancel_error'.tr;
        break;
      case DioErrorType.other:
        break;
    }
    if (_errorCode != null && _errorMessage != null) {
      return _result.copyWith(
        result: false,
        resultCode: _errorCode,
        message: _errorMessage,
      );
    }
    return _responseUnknownErrorHandler<T>();
  }

  /// 未知异常处理
  ApiClientResult<T> _responseUnknownErrorHandler<T>() {
    final _unknownError = UnknownError();
    return ApiClientResult<T>(
      result: false,
      resultCode: _unknownError.errorCode,
      message: _unknownError.errorMessage,
    );
  }

  // /// 加载组件
  // static Loading? _loading;

  // /// 显示loading
  // void _showLoading() {
  //   if (get_x.Get.context != null) {
  //     try {
  //       ApiClient._loading ??= Loading();
  //       showDialog<dynamic>(
  //         context: get_x.Get.context!,
  //         barrierDismissible: false,
  //         builder: (BuildContext context) {
  //           return ApiClient._loading!;
  //         },
  //       );
  //     } catch (_) {}
  //   }
  // }

  // /// 隐藏loading
  // void _hideLoading() {
  //   if (get_x.Get.context != null &&
  //       ApiClient._loading != null &&
  //       ApiClient._requestList.isEmpty) {
  //     try {
  //       ApiClient._loading!.hide(get_x.Get.context!);
  //       ApiClient._loading = null;
  //     } catch (_) {}
  //   }
  // }

  /// toast 取消函数
  static DSOverlayFutureFunc? _toastCancelFunc;

  /// 显示 loading，全局只能有一个 loading
  void _showLoading({String? text}) {
    try {
      _toastCancelFunc ??=
          DSToast.show(type: DSToastType.loading, text: text ?? 'loading'.tr);
    } catch (_) {}
  }

  /// 隐藏 loading
  Future<void> _hideLoading() async {
    if (ApiClient._toastCancelFunc != null && ApiClient._requestList.isEmpty) {
      try {
        await _toastCancelFunc!();
        ApiClient._toastCancelFunc = null;
      } catch (_) {}
    }
  }

  /// 显示 toast，全局只能有一个 toast
  void _showErrorToast({
    required String text,
    bool showErrorToast = false,
  }) {
    if (showErrorToast) {
      DSToast.show(text: text, multiline: true, maxLines: 2);
    }
  }
}
