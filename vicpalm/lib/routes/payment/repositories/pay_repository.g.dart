// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pay_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _PayApis implements PayApis {
  _PayApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<PayFrpcodesModelEntity>> getPreCodes() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<PayFrpcodesModelEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/settlement/frpCodes',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<PayFrpcodesModelEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<PayResultWechatEntity>> payProductOrder(
      orderCode, password, deductBalance, frpCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'orderCode': orderCode,
      r'password': password,
      r'deductBalance': deductBalance,
      r'frpCode': frpCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<PayResultWechatEntity>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/customerorder/unipay_thirdpay',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<PayResultWechatEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<PayResultWechatEntity>> payProductOrderTest(
      orderCode, password, deductBalance, frpCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'orderCode': orderCode,
      r'password': password,
      r'deductBalance': deductBalance,
      r'frpCode': frpCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<PayResultWechatEntity>>(Options(
                method: 'POST', headers: <String, dynamic>{}, extra: _extra)
            .compose(
                _dio.options, '/order/atest/customerorder/unipay_thirdpay_test',
                queryParameters: queryParameters, data: _data)
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<PayResultWechatEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<PayResultWechatEntity>> payShoppingCartOrder(
      carts, vipCouponCodesPram, password, deductBalance, frpCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'carts': carts,
      r'vipCouponCodesPram': vipCouponCodesPram,
      r'password': password,
      r'deductBalance': deductBalance,
      r'frpCode': frpCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<PayResultWechatEntity>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/cart/submitCartsPay',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<PayResultWechatEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<PayResultWechatEntity>> payShoppingCartOrderTest(
      carts, vipCouponCodesPram, password, deductBalance, frpCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'carts': carts,
      r'vipCouponCodesPram': vipCouponCodesPram,
      r'password': password,
      r'deductBalance': deductBalance,
      r'frpCode': frpCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<PayResultWechatEntity>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/atest/callPay',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<PayResultWechatEntity>.fromJson(_result.data!);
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
