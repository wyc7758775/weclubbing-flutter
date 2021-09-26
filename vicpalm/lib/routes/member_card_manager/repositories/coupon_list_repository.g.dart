// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coupon_list_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _CouponListApis implements CouponListApis {
  _CouponListApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<CouponEntity>> couponListRepository(
      {required userCode,
      required storeCode,
      required status,
      required index,
      required limit}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'userCode': userCode,
      r'storeCode': storeCode,
      r'status': status,
      r'index': index,
      r'limit': limit
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CouponEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/cloud/vip/system/vip/coupon/issue/couponPageList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CouponEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<CouponList>>>
      checkPreChangeReturnCouponListRepository(
          {required userCode, required storeCode, required price}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'userCode': userCode,
      r'storeCode': storeCode,
      r'price': price
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(_setStreamType<
        ApiClientResult<List<CouponList>>>(Options(
            method: 'GET', headers: <String, dynamic>{}, extra: _extra)
        .compose(_dio.options,
            '/cloud/vip/system/vip/coupon/issue/checkPreChangeReturnCouponList',
            queryParameters: queryParameters, data: _data)
        .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<CouponList>>.fromJson(_result.data!);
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
