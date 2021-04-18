import 'package:dio/dio.dart';

/// 网络异常类
class BadNetworkApiError extends DioError {
  /// 构造
  BadNetworkApiError()
      : super(requestOptions: RequestOptions(path: 'BadNetworkApiError'));
}
