// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _AddressApis implements AddressApis {
  _AddressApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<AddressListResponse>> getAddressList() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<AddressListResponse>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/customeraddress/list',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<AddressListResponse>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CustomerAddressResponse>> delAddress(id) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'id': id};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CustomerAddressResponse>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/customeraddress/del',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<CustomerAddressResponse>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CustomerAddressResponse>> saveAddress(
      address,
      linkman,
      phone,
      provinceName,
      provinceCode,
      cityName,
      cityCode,
      areaName,
      areaCode,
      isDefault) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'address': address,
      r'linkman': linkman,
      r'phone': phone,
      r'provinceName': provinceName,
      r'provinceCode': provinceCode,
      r'cityName': cityName,
      r'cityCode': cityCode,
      r'areaName': areaName,
      r'areaCode': areaCode,
      r'isDefault': isDefault
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CustomerAddressResponse>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/customeraddress/save',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<CustomerAddressResponse>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CustomerAddressResponse>> editAddress(
      id,
      address,
      linkman,
      phone,
      provinceName,
      provinceCode,
      cityName,
      cityCode,
      areaName,
      areaCode,
      isDefault) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'id': id,
      r'address': address,
      r'linkman': linkman,
      r'phone': phone,
      r'provinceName': provinceName,
      r'provinceCode': provinceCode,
      r'cityName': cityName,
      r'cityCode': cityCode,
      r'areaName': areaName,
      r'areaCode': areaCode,
      r'isDefault': isDefault
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CustomerAddressResponse>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/customeraddress/save',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<CustomerAddressResponse>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<City>>> getCityList({pcode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'pcode': pcode};
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<City>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/city/list',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<City>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<City>>> getProvinceChildren({pcode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'pcode': pcode};
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<City>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/city/childrenAll',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<City>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<CountyOrAreaClassifyData>>> getCityChildren(
      {pcode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'pcode': pcode};
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<CountyOrAreaClassifyData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/city/children',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<CountyOrAreaClassifyData>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<ProvinceClassifyData>>>
      getCityChildrenClassification({pcode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'pcode': pcode};
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<ProvinceClassifyData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/city/childrenClassification',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<ProvinceClassifyData>>.fromJson(_result.data!);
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
