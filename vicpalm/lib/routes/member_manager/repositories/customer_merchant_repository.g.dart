// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_merchant_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _CustomerMerchantListModelApis implements CustomerMerchantListModelApis {
  _CustomerMerchantListModelApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<CustomerMerchantListModelEntity>>
      getCustomerMerchantListModel(
          merchantCode, orderBy, orderValue, index, limit) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'orderBy': orderBy,
      r'orderValue': orderValue,
      r'index': index,
      r'limit': limit
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CustomerMerchantListModelEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/radar/merchant/merchantCustomerList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CustomerMerchantListModelEntity>.fromJson(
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
