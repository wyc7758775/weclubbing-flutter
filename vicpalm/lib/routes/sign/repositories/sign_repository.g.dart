// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _SignApis implements SignApis {
  _SignApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<SignInResponseData>> signInUsernamePassword(
      {required username,
      required password,
      required loginType,
      required key}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'username': username,
      r'password': password,
      r'loginType': loginType,
      r'key': key
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<SignInResponseData>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/login/client',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<SignInResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetWechatOpenIdResponseData>> getWechatOpenId(
      {required code}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'code': code};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetWechatOpenIdResponseData>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/wechat/authorization_app',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetWechatOpenIdResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<SignInResponseData>> signInWechat(
      {required appId,
      required openId,
      required unionId,
      phone,
      required key}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'appId': appId,
      r'openId': openId,
      r'unionId': unionId,
      r'phone': phone,
      r'key': key
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<SignInResponseData>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/miniprogram/login',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<SignInResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<SignInResponseData>> signUpPhonePassword(
      {required phone,
      required captcha,
      required validCaptcha,
      required key,
      required password}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'phone': phone,
      r'captcha': captcha,
      r'validCaptcha': validCaptcha,
      r'key': key,
      r'password': password
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<SignInResponseData>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/register/client',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<SignInResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<String>> getCaptchaSecret(
      {required url, required key}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'url': url, r'key': key};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<String>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/captcha/client',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<String>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> getSignInWechatPhoneCaptcha(
      {required phone, required captcha, required key}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'phone': phone,
      r'captcha': captcha,
      r'key': key
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/valid/phone/wechat/captcha/client',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<String>> validSignInWechatPhoneCaptcha(
      {required phone, required captcha, required key}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'phone': phone,
      r'captcha': captcha,
      r'key': key
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<String>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/valid/phone/wechat',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<String>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<String>> getSignUpPhoneCaptcha(
      {required phone, required captcha, required key}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'phone': phone,
      r'captcha': captcha,
      r'key': key
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<String>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/valid/phone/captcha/client',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<String>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> validSignUpPhoneCaptcha(
      {required phone, required captcha, required key}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'phone': phone,
      r'captcha': captcha,
      r'key': key
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/valid/phone',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<String>> getSignResetPasswordCaptcha(
      {required phone, required captcha, required key}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'phone': phone,
      r'captcha': captcha,
      r'key': key
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<String>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/remote/auth/user/profile/reset/password/captcha/client',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<String>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<String>> signResetPassword(
      {required phone,
      required captcha,
      required key,
      required password}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'phone': phone,
      r'captcha': captcha,
      r'key': key,
      r'password': password
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<String>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/auth/user/profile/reset/password',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<String>.fromJson(_result.data!);
    return value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }
}
