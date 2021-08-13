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
      getCustomerDetailsChartEntity(merchantCode, customerId) async {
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
  Future<ApiClientResult<CustomerDetailsInfoDataEntity>>
      getCustomerDetailsEntity(
          merchantCode, customerId, userId, userType) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'customerId': customerId,
      r'userId': userId,
      r'userType': userType
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CustomerDetailsInfoDataEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/collect/getMyCustomerDetail',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<CustomerDetailsInfoDataEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> getCustomerSourcesEntity(
      merchantCode, customerId, userId, batch) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'customerId': customerId,
      r'userId': userId,
      r'batch': batch
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/collect/getCustomerSources',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CustomerOptEntity>> getCustomerOtpEntity(
      merchantCode, userId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'userId': userId
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CustomerOptEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/merchant/customerOtp',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CustomerOptEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> getCustomerOtpListEntity(merchantCode,
      userId, customerId, userType, index, limit, orderBy, orderValue) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'userId': userId,
      r'customerId': customerId,
      r'userType': userType,
      r'index': index,
      r'limit': limit,
      r'orderBy': orderBy,
      r'orderValue': orderValue
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/merchant/customerOtpList',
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
