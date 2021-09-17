// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _HomeApis implements HomeApis {
  _HomeApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<List<GetAdvertListResponseData>>> getAdvertList(
      cityId, channel) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'cityId': cityId,
      r'channel': channel
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetAdvertListResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/advert',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<GetAdvertListResponseData>>.fromJson(
        _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetRecommendMerchantListResponseData>>>
      getRecommendMerchantList(type, recommendType, skip, limit) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'type': type,
      r'recommendType': recommendType,
      r'skip': skip,
      r'limit': limit
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(_setStreamType<
            ApiClientResult<List<GetRecommendMerchantListResponseData>>>(
        Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
            .compose(_dio.options, '/remote/biz/recommend/merchant/list/filter',
                queryParameters: queryParameters, data: _data)
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<GetRecommendMerchantListResponseData>>.fromJson(
            _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetProductListResponseData>> getProductList(
      pageIndex,
      pageLimit,
      productTypeCode,
      addressType,
      sortType,
      sortOrder,
      tagCodes,
      lng,
      lat,
      typeCodes,
      excludedProductTypeCodes,
      hidden,
      locationCityId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'productTypeCode': productTypeCode,
      r'addressType': addressType,
      r'sortType': sortType,
      r'sortOrder': sortOrder,
      r'tagCodes': tagCodes,
      r'lng': lng,
      r'lat': lat,
      r'typeCodes': typeCodes,
      r'excludedProductTypeCodes': excludedProductTypeCodes,
      r'hidden': hidden,
      r'locationCityId': locationCityId
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetProductListResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/fastevent/homePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetProductListResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetRecommendProductListResponseData>>
      getRecommendProductList(index, limit) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'index': index,
      r'limit	': limit
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetRecommendProductListResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/fastevent/fastevent/specialPage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<GetRecommendProductListResponseData>.fromJson(
        _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetVideoPlazaListResponseData>> getVideoPlazaList(
      index, limit) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'index': index,
      r'limit	': limit
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetVideoPlazaListResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/video/getVideoList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetVideoPlazaListResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetChatroomListResponseData>>> getChatroomList(
      type, tagCode, skip, limit, orderBy, lng, lat, firstTime) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'type': type,
      r'tagCode': tagCode,
      r'skip': skip,
      r'limit': limit,
      r'orderBy': orderBy,
      r'lng': lng,
      r'lat': lat,
      r'firstTime': firstTime
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetChatroomListResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/im/chatroom/merchant/list',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<GetChatroomListResponseData>>.fromJson(
        _result.data!);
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
