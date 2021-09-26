import 'package:dio/dio.dart';
import 'package:dio/adapter.dart';
import 'package:dio/native_imp.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/errors/request_bad_network_error.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/errors/response_internal_server_error.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/errors/response_unauthorized_error.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/request_authorized_common_options_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/request_bad_network_error_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/request_common_headers_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/response_internal_server_error_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/interceptors/response_unauthorized_error_interceptor.dart';
import 'package:com_weclubbing_vicpalm/commons/api_client/transformer/isolate_transformer.dart';
import 'package:com_weclubbing_vicpalm/commons/exceptions/exceptions.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';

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

  /// 请求
  @override
  Future<Response<T>> fetch<T>(RequestOptions requestOptions) async {
    try {
      return super.fetch(requestOptions);
    } on RequestBadNetworkError catch (e) {
      /// 网络错误
      throw RequestBadNetworkErrorException(message: e.errorMessage);
    } on ResponseInternalServerError catch (e) {
      /// 服务器错误
      throw ResponseInternalServerErrorException(message: e.errorMessage);
    } on ResponseUnauthorizedError catch (e) {
      /// 为登录认证错误
      throw ResponseUnauthorizedErrorException(message: e.errorMessage);
    } on DioError catch (e) {
      /// 未知错误
      throw UnknownErrorException(message: e.message);
    } on Exception catch (e) {
      /// 未知错误
      throw UnknownErrorException(message: e.toString());
    }
  }
}
