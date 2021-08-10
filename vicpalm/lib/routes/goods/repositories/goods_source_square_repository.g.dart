// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_source_square_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _GoodsSourceSquareApis implements GoodsSourceSquareApis {
  _GoodsSourceSquareApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<GoodsSourceSquareData>> getGoodsSpecList(
      {statuses,
      tagCodes,
      storeCode,
      hidden,
      keyword,
      excludedTypeCodes,
      sortType,
      sortOrder,
      pageIndex,
      pageLimit}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'statuses': statuses,
      r'tagCodes': tagCodes,
      r'storeCode': storeCode,
      r'hidden': hidden,
      r'keyword': keyword,
      r' excludedTypeCodes': excludedTypeCodes,
      r'sortType': sortType,
      r'sortOrder': sortOrder,
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GoodsSourceSquareData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/page',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GoodsSourceSquareData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GoodsSourceEntity>> getProductInfo(productCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'productCode': productCode};
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GoodsSourceEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/info',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<GoodsSourceEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<ParamsEntity>> getParams(productCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'productCode': productCode};
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<ParamsEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/getParams',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<ParamsEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> agentSupply(agentCode, productCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'agentCode': agentCode,
      r'productCode': productCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/new',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> agentTheShop(storeCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'storeCode': storeCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/newAll',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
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
