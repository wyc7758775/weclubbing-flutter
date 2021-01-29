import 'package:dio/dio.dart';

import 'package:weclubbing/commons/api_client/api_errors/api_error_message_error.dart';

/// api 异常拦截器
class ApiErrorMessageInterceptor extends Interceptor {
  @override
  Future onResponse(Response response) async {
    if (response != null) {
      if (response.data != null) {
        final error = ApiErrorMessageError.fromJson(
          response.data as Map<String, dynamic>,
        );
        if (error.errorMessage != null) {
          return error;
        }
      }
    }
    return null;
  }
}
