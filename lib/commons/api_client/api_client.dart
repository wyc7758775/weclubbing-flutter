import 'package:dio/dio.dart';

import 'package:weclubbing/commons/api_client/api_errors/api_error_message_error.dart';
import 'package:weclubbing/commons/api_client/api_errors/bad_network_api_error.dart';
import 'package:weclubbing/commons/api_client/api_errors/internal_server_api_error.dart';
import 'package:weclubbing/commons/api_client/api_errors/unauthorized_api_error.dart';
import 'package:weclubbing/commons/api_client/interceptors/auth_interceptor.dart';
import 'package:weclubbing/commons/exceptions/exceptions.dart';

/// api 客户端方法
enum ApiClientMethod {
  /// api 客户端 get 方法
  get,

  /// api 客户端 post 方法
  post
}

/// api 客户端 dio
class ApiClient {
  /// dio 实例
  final Dio dio;

  /// 初始化
  ApiClient(this.dio) {
    /// 设置权限拦截器
    dio.interceptors.add(AuthInterceptor());
  }

  /// 请求
  Future<Response<T>> base<T>(
    ApiClientMethod method,
    String path, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      switch (method) {
        case ApiClientMethod.get:
          return dio.get<T>(path,
              queryParameters: queryParameters,
              options: options,
              cancelToken: cancelToken);
        case ApiClientMethod.post:
          return dio.post<T>(path,
              data: data,
              queryParameters: queryParameters,
              options: options,
              cancelToken: cancelToken);
        default:
          throw ApiErrorMessageError(
            errorMessage: "None ApiClientMethod!",
          );
      }
    } on BadNetworkApiError {
      throw BadNetworkException();
    } on InternalServerApiError {
      throw InternalServerException();
    } on UnauthorizedApiError {
      throw UnauthenticatedException();
    } on ApiErrorMessageError catch (e) {
      throw ApiErrorMessageException(errorMessage: e.errorMessage);
    } on DioError catch (e) {
      throw ApiErrorMessageError(
        errorMessage: e.message,
      );
    }
  }

  /// get 请求
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async =>
      base<T>(ApiClientMethod.get, path,
          queryParameters: queryParameters,
          options: options,
          cancelToken: cancelToken);

  /// post 请求
  Future<Response<T>> post<T>(
    String path, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async =>
      base<T>(ApiClientMethod.post, path,
          data: data,
          queryParameters: queryParameters,
          options: options,
          cancelToken: cancelToken);
}
