// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_details_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _CustomerDetailsApis implements CustomerDetailsApis {
  _CustomerDetailsApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<CustomerDetailsChartEntityEntity>>
      getCustomerDetailsEntity(merchantCode, customerId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'customerId': customerId
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CustomerDetailsChartEntityEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/radar/merchant/getCustomerChartLine',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CustomerDetailsChartEntityEntity>.fromJson(
        _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CustomerDetailsInfoEntity>> getCustomerDetailEntity(
      merchantCode, userId, customerId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'userId': userId,
      r'customerId': customerId
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CustomerDetailsInfoEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/collect/getCustomerDetail',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<CustomerDetailsInfoEntity>.fromJson(_result.data!);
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
