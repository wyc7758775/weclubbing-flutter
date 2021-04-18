import 'package:dio/dio.dart';

/// 登录认证异常类
class UnauthorizedApiError extends DioError {
  /// 构造
  UnauthorizedApiError()
      : super(requestOptions: RequestOptions(path: 'UnauthorizedApiError'));
}
