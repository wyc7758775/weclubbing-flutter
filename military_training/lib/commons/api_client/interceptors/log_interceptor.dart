import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// 打印拦截器
class LogInterceptor extends Interceptor {
  /// 构造
  LogInterceptor();

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final _buffer = StringBuffer();
    _buffer.writeln('********** ApiClient Request Start **********');
    _buffer.writeln('uri: ${options.uri}');
    _buffer.writeln('method: ${options.method}');
    _buffer.writeln('queryParameters: ${options.queryParameters.toString()}');
    _buffer.writeln('data: ${options.data.toString()}');
    _buffer.writeln('extra: ${options.extra}');
    _buffer.writeln('********** ApiClient Request End **********');
    debugPrint(_buffer.toString());

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    final _buffer = StringBuffer();
    _buffer.writeln('********** ApiClient Response Start **********');
    _buffer.writeln('uri: ${response.requestOptions.uri}');
    _buffer.writeln('method: ${response.requestOptions.method}');
    _buffer.writeln('queryParameters: ${response.requestOptions.queryParameters.toString()}');
    _buffer.writeln('statusCode: ${response.statusCode}');
    _buffer.writeln('response: ${response.toString()}');
    _buffer.writeln('********** ApiClient Response End **********');
    debugPrint(_buffer.toString());

    handler.next(response);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    final _buffer = StringBuffer();
    _buffer.writeln('********** ApiClient Error Start **********');
    _buffer.writeln('uri: ${err.requestOptions.uri}');
    _buffer.writeln('method: ${err.requestOptions.method}');
    _buffer.writeln('queryParameters: ${err.requestOptions.queryParameters.toString()}');
    _buffer.writeln('statusCode: ${err.response?.statusCode}');
    _buffer.writeln('response: ${err.response.toString()}');
    _buffer.writeln('error: ${err.toString()}');
    _buffer.writeln('********** ApiClient Error End **********');
    debugPrint(_buffer.toString());

    handler.next(err);
  }
}
