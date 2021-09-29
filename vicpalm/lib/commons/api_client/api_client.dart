import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:dio/dio.dart';
import 'package:dio/adapter.dart';
import 'package:dio/native_imp.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/errors/errors.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/request_authorized_common_options_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/request_bad_network_error_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/request_common_headers_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/response_internal_server_error_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/response_unauthorized_error_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/transformer/isolate_transformer.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart' show Trans;
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// api 客户端 dio
class ApiClient extends DioForNative {
  /// 单例
  static ApiClient? _singleton;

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

    /// 设置 response 拦截器(请注意顺序)
    interceptors.add(ResponseInternalServerErrorInterceptor());
    interceptors.add(ResponseUnauthorizedErrorInterceptor());

    /// TODO 网络请求缓存
    // interceptors.add(
    //   DioCacheManager(
    //     CacheConfig(baseUrl: Env.data.apiBaseUrl),
    //   ).interceptor,
    // );

    /// 开发模式下，设置打印拦截器
    if (Env().data.debugApiClient) {
      interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
        ),
      );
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
    if (showLoading) {
      _showLoading();
    }
    try {
      final _response = await request<dynamic>(
        path,
        data: body,
        queryParameters: query,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      await _hideLoading();
      onSuccess?.call();
      return _responseSuccessHanlder<T>(_response);
    } catch (err) {
      await _hideLoading();
      onError?.call();
      final _result = _responseDioErrorHanlder<T>(err);
      if (showErrorToast) {
        _showErrorToast(_result.message!);
      }
      return _result;
    }
  }

  /// dio 结果处理
  ApiClientResult<T> _responseSuccessHanlder<T>(Response<dynamic> res) {
    if (res.data is DioError) {
      return _responseDioErrorHanlder(res.data as DioError);
    }
    try {
      return ApiClientResult<T>.fromJson(res.data as Map<String, dynamic>?);
    } catch (_) {
      return _responseDioErrorHanlder(JsonDecodeError());
    }
  }

  /// dio 异常处理
  ApiClientResult<T> _responseDioErrorHanlder<T>(dynamic err) {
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
    return _responseUnknownErrorHanlder<T>();
  }

  /// 未知异常处理
  ApiClientResult<T> _responseUnknownErrorHanlder<T>() {
    final _unknownError = UnknownError();
    return ApiClientResult<T>(
      result: false,
      resultCode: _unknownError.errorCode,
      message: _unknownError.errorMessage,
    );
  }

  /// toast 取消函数
  DSOverlayFutureFunc? _toastCancelFunc;

  /// 显示 loading，全局只能有一个 loading
  void _showLoading({String? text}) {
    _toastCancelFunc =
        DSToast.show(type: DSToastType.loading, text: text ?? 'loading'.tr);
  }

  /// 隐藏 loading
  Future<void> _hideLoading() async {
    if (_toastCancelFunc != null) {
      await _toastCancelFunc!();
    }
  }

  /// 显示 toast，全局只能有一个 toast
  void _showErrorToast(String text) {
    DSToast.show(text: text);
  }
}
