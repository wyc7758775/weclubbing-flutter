// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _SignApis implements SignApis {
  _SignApis(this._dio, {this.baseUrl}) {
    ArgumentError.checkNotNull(_dio, '_dio');
  }

  final Dio _dio;

  String baseUrl;

  @override
  Future<SignInResponseModel> signIn(username, password, loginType, key) async {
    ArgumentError.checkNotNull(username, 'username');
    ArgumentError.checkNotNull(password, 'password');
    ArgumentError.checkNotNull(loginType, 'loginType');
    ArgumentError.checkNotNull(key, 'key');
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'username': username,
      r'password': password,
      r'loginType': loginType,
      r'key': key
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.request<Map<String, dynamic>>(
        '/remote/login/client',
        queryParameters: queryParameters,
        options: RequestOptions(
            method: 'POST',
            headers: <String, dynamic>{},
            extra: _extra,
            baseUrl: baseUrl),
        data: _data);
    final value = SignInResponseModel.fromJson(_result.data);
    return value;
  }
}
