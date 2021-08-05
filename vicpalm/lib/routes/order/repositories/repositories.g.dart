// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repositories.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _OrderApis implements OrderApis {
  _OrderApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<OrderInfoEntity>> getOrderInfo(_spi, code) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'_spi': _spi, r'code': code};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<OrderInfoEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/batchOrder/info',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<OrderInfoEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<OrderListResponseEntity>> getOrderList(
      _spi, pageIndex, pageLimit,
      [statuses, status, statusCode, keyword]) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'_spi': _spi,
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'statuses': statuses,
      r'status': status,
      r'statusCode': statusCode,
      r'keyword': keyword
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<OrderListResponseEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/batchOrder/memberOrders',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<OrderListResponseEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<String>> cancelOrder(_spi, orderCodes) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'_spi': _spi,
      r'orderCodes': orderCodes
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<String>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/batchOrder/cancel',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<String>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<String>> finish(_spi, orderCodes) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'_spi': _spi,
      r'orderCodes': orderCodes
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<String>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/batchOrder/finish',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<String>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<LogisticsEntity>> search(num) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'num': num};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<LogisticsEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/tracking/search',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<LogisticsEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<ShoppingCartSubmitResponseEntity>>> getCartCoupon(
      userCode, operate, param, provinceCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'userCode': userCode,
      r'operate': operate,
      r'param': param,
      r'provinceCode': provinceCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<ShoppingCartSubmitResponseEntity>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/cloud/vip/system/vip/coupon/calculationCartCoupon',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<ShoppingCartSubmitResponseEntity>>.fromJson(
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
