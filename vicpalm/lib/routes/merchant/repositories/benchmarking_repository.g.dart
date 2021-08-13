// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'benchmarking_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _BenchmarkingApis implements BenchmarkingApis {
  _BenchmarkingApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<List<BenchmarkEntity>>> getBenchmark(
      {tagCode,
      type,
      skip,
      limit,
      orderBy,
      filter,
      recommendType,
      provinceId,
      merchantCityId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'tagCode': tagCode,
      r'type': type,
      r'skip': skip,
      r'limit': limit,
      r'orderBy': orderBy,
      r'filter': filter,
      r'recommendType': recommendType,
      r'provinceId': provinceId,
      r'merchantCityId': merchantCityId
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<BenchmarkEntity>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/biz/recommend/merchant/list/filter',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<BenchmarkEntity>>.fromJson(_result.data!);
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
