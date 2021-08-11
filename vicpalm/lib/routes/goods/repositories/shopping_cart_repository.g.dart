// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_cart_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _ShoppingCartApis implements ShoppingCartApis {
  _ShoppingCartApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<List<ShoppingCartEntity>>> getCartList(_spi) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'_spi': _spi};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<ShoppingCartEntity>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/cart/listCart',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<ShoppingCartEntity>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> delCart(_spi, ids) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'_spi': _spi, r'ids': ids};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/cart/delCarts',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> addCart(
      eventCode, skuProperties, onshelfCode, num,
      {address,
      phone,
      linkman,
      customerOrderMemo,
      refUserCode,
      startDeliveryTime,
      endDeliveryTime}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'eventCode': eventCode,
      r'skuProperties': skuProperties,
      r'onshelfCode': onshelfCode,
      r'num': num,
      r'address': address,
      r'phone': phone,
      r'linkman': linkman,
      r'customerOrderMemo': customerOrderMemo,
      r'refUserCode': refUserCode,
      r'startDeliveryTime': startDeliveryTime,
      r'endDeliveryTime': endDeliveryTime
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/cart/newCart',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<void> updateNum(_spi, cartCode, num) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'_spi': _spi,
      r'cartCode': cartCode,
      r'num': num
    };
    final _data = <String, dynamic>{};
    await _dio.fetch<void>(_setStreamType<void>(
        Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
            .compose(_dio.options, '/order/cart/updateNum',
                queryParameters: queryParameters, data: _data)
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    return null;
  }

  @override
  Future<ApiClientResult<int>> getShoppingCartCount() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<int>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/cart/count',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<int>.fromJson(_result.data!);
    return value;
  }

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
  Future<ApiClientResult<void>> getRecommendedEvent(
      {pageIndex,
      pageLimit,
      keyword,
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
        _setStreamType<ApiClientResult<void>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/fastevent/storePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<void>.fromJson(_result.data!);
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
