import 'package:dio/dio.dart';

// import 'package:com_weclubbing_vicpalm/commons/api_client/errors/response_data_error.dart';

/// 返回数据异常拦截器
class ResponseDataErrorInterceptor extends Interceptor {
  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    // {result: false, resultCode: auth.login.unknown.error, message: 用户不存在!, data: null}
    // if (response.data != null) {
    //   final error = ApiErrorMessageError.fromJson(
    //     response.data as Map<String, dynamic>,
    //   );
    //   if (error.errorMessage != null) {
    //     return error;
    //   }
    // }
    handler.next(response);
  }
}
