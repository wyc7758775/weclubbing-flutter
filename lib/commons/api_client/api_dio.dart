import 'package:dio/dio.dart';
// import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'package:weclubbing/commons/api_client/interceptors/api_error_message_interceptor.dart';
import 'package:weclubbing/commons/api_client/interceptors/bad_network_error_interceptor.dart';
import 'package:weclubbing/commons/api_client/interceptors/common_headers_interceptor.dart';
import 'package:weclubbing/commons/api_client/interceptors/internal_server_error_interceptor.dart';
import 'package:weclubbing/commons/api_client/interceptors/unauthorized_interceptor.dart';
import 'package:weclubbing/commons/api_client/transformer/isolate_transformer.dart';
import 'package:weclubbing/constants/env.dart';

/// api 客户端 dio
class ApiDio {
  /// dio 实例
  final Dio dio;

  /// 初始化
  ApiDio(this.dio) {
    /// 设置适配器
    dio.transformer = IsolateTransformer();

    /// 设置基础 url
    dio.options.baseUrl = Env.data.apiBaseUrl;

    /// 设置连接失效时间
    dio.options.connectTimeout = const Duration(minutes: 3).inMilliseconds;

    /// 设置返回失效时间
    dio.options.receiveTimeout = const Duration(minutes: 3).inMilliseconds;

    /// 设置 request 请求拦截器

    /// 设置通用拦截器
    dio.interceptors.add(CommonHeadersInterceptor());

    /// 设置 response 请求拦截器

    /// TODO 网络请求缓存
    // dio.interceptors.add(
    //   DioCacheManager(
    //     CacheConfig(baseUrl: Env.data.apiBaseUrl),
    //   ).interceptor,
    // );

    /// 设置 error 异常拦截器

    /// 设置网络异常拦截器
    dio.interceptors.add(BadNetworkErrorInterceptor());

    /// 设置服务器拦截器
    dio.interceptors.add(InternalServerErrorInterceptor());

    /// 设置登录认证异常拦截器
    dio.interceptors.add(UnauthorizedInterceptor());

    /// 设置 api 请求异常拦截器
    dio.interceptors.add(ApiErrorMessageInterceptor());

    /// 开发模式下，设置打印拦截器
    // if (Env.data.debugApiClient) {
    //   dio.interceptors.add(PrettyDioLogger(
    //     requestHeader: true,
    //     requestBody: true,
    //     responseHeader: true,
    //     // responseBody: true,
    //     // error: true,
    //     // compact: true,
    //   ));
    // }
  }
}
