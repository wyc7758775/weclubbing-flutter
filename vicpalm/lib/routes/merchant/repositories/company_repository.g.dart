// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _CompanyApis implements CompanyApis {
  _CompanyApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<CompanyInfo>> getCompanyInfo(merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CompanyInfo>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/merchant/info',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CompanyInfo>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<CompanyInfoConfig>>> getCompanyConfig(
      merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<CompanyInfoConfig>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/remote/biz/merchant/config/value/merchantConfig',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<CompanyInfoConfig>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CompanyStatus>> getCompanyStatus(merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CompanyStatus>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/merchant/status',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CompanyStatus>.fromJson(_result.data!);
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
