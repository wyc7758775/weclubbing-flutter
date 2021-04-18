import 'package:dio/dio.dart';

/// 服务器异常类
class InternalServerApiError extends DioError {
  /// 构造
  InternalServerApiError()
      : super(requestOptions: RequestOptions(path: 'InternalServerApiError'));
}
