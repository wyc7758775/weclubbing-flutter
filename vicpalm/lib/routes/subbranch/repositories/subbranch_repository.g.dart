// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subbranch_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _SubbranchApis implements SubbranchApis {
  _SubbranchApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<SubbranchListEntity>> searchSubbranchRepository(
      merchantCode, index, limit, orderBy, orderValue, searchValue) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'index': index,
      r'limit': limit,
      r'orderBy': orderBy,
      r'orderValue': orderValue,
      r'searchValue': searchValue
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<SubbranchListEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/merchant/branchesList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<SubbranchListEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<SubbranchListEntity>> getSubbranchWithTimeRepository(
      merchantCode,
      index,
      limit,
      orderBy,
      orderValue,
      startTime,
      endTime) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'index': index,
      r'limit': limit,
      r'orderBy': orderBy,
      r'orderValue': orderValue,
      r'startTime': startTime,
      r'endTime': endTime
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<SubbranchListEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/merchant/branchesList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<SubbranchListEntity>.fromJson(_result.data!);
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
