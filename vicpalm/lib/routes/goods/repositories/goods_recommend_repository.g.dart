// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_recommend_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _GoodsRecommendApis implements GoodsRecommendApis {
  _GoodsRecommendApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<String>> getRecommendedBusinessCode(variable) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'variable': variable};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<String>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/variableconfig/get',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<String>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<EventTypesEntity>> getEventTypes(
      storeCode, countEvent, excludeEmpty, statuses, typeCodes) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': storeCode,
      r'countEvent': countEvent,
      r'excludeEmpty': excludeEmpty,
      r'statuses': statuses,
      r'typeCodes': typeCodes
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<EventTypesEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/eventType/getEventTypes',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<EventTypesEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GoodsRecommendEntity>> getRecommendedEvent(
      {pageIndex,
      pageLimit,
      keyword,
      typeCodes,
      sortType,
      sortOrder,
      merchantCode,
      storeCode,
      categoryCode,
      addressType,
      productTypeCode,
      productTypeCodes,
      excludedProductTypeCodes,
      hidden}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'keyword': keyword,
      r'typeCodes': typeCodes,
      r'sortType': sortType,
      r'sortOrder': sortOrder,
      r'merchantCode': merchantCode,
      r'storeCode': storeCode,
      r'categoryCode': categoryCode,
      r'addressType': addressType,
      r'productTypeCode': productTypeCode,
      r'productTypeCodes': productTypeCodes,
      r'excludedProductTypeCodes': excludedProductTypeCodes,
      r'hidden': hidden
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GoodsRecommendEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/fastevent/storeHomePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<GoodsRecommendEntity>.fromJson(_result.data!);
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
