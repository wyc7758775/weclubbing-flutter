// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'freight_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _FreightApis implements FreightApis {
  _FreightApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<dynamic>> addTemplate(
      {required name,
      required storeCode,
      code,
      required sourceProvinceCode,
      required sourceCityCode,
      required sourceAreaCode,
      sourceAddress,
      required chargeType,
      freeShippAreaList,
      notlogisticAreaList,
      payAreaList}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'name': name,
      r'storeCode': storeCode,
      r'code': code,
      r'sourceProvinceCode': sourceProvinceCode,
      r'sourceCityCode': sourceCityCode,
      r'sourceAreaCode': sourceAreaCode,
      r'sourceAddress': sourceAddress,
      r'chargeType': chargeType,
      r'freeShippAreaList': freeShippAreaList,
      r'notlogisticAreaList': notlogisticAreaList,
      r'payAreaList': payAreaList
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/logisticstemple/addTemplate',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<FerightEntity>>> getFreightList(
      {required index, required ssdid, required storeCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'index': index,
      r'ssdid': ssdid,
      r'storeCode ': storeCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<FerightEntity>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/logisticstemple/page',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<FerightEntity>>.fromJson(_result.data!);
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
