// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _AppApis implements AppApis {
  _AppApis(this._dio, {this.baseUrl}) {
    ArgumentError.checkNotNull(_dio, '_dio');
  }

  final Dio _dio;

  String baseUrl;

  @override
  Future<RsaResponseModel> getRsa() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.request<Map<String, dynamic>>('/remote/rsa',
        queryParameters: queryParameters,
        options: RequestOptions(
            method: 'GET',
            headers: <String, dynamic>{},
            extra: _extra,
            baseUrl: baseUrl),
        data: _data);
    final value = RsaResponseModel.fromJson(_result.data);
    return value;
  }
}
