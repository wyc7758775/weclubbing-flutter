// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _CompanyApis implements CompanyApis {
  _CompanyApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<CompanyInfo>> getCompanyInfo(merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CompanyInfo>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/merchant/info',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CompanyInfo>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<CompanyInfoConfig>>> getCompanyConfig(
      merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<CompanyInfoConfig>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/remote/biz/merchant/config/value/merchantConfig',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<CompanyInfoConfig>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CompanyStatus>> getCompanyStatus(merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CompanyStatus>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/merchant/status',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CompanyStatus>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<CompanyNewsType>>> getCompanyNewsTypeList(
      merchantCode, hidden) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'hidden': hidden
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<CompanyNewsType>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/remote/biz/user/merchant/news/published/type/list',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<CompanyNewsType>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CompanyNews>> getCompanyNewsList(
      merchantCode, page, limit, setMerchant, includePlatform, scope) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'page': page,
      r'limit': limit,
      r'setMerchant': setMerchant,
      r'includePlatform': includePlatform,
      r'scope': scope
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CompanyNews>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/merchant/news/page',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CompanyNews>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CompanyGoodsType>> getCompanyGoodsTypeList(
      merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CompanyGoodsType>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/eventType/getEventTypes',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CompanyGoodsType>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CompanyGoods>> getCompanyGoodsList(
      merchantCode, page) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': merchantCode,
      r'page': page
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CompanyGoods>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/fastevent/storeHomePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CompanyGoods>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<Map<String, int>>> countByMerchantCode(
      merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<Map<String, int>>>(Options(
                method: 'GET', headers: <String, dynamic>{}, extra: _extra)
            .compose(
                _dio.options, '/remote/biz/usermerchantrel/countByMerchantCode',
                queryParameters: queryParameters, data: _data)
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<Map<String, int>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<Map<dynamic, dynamic>>> merchantHot(
      merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<Map<dynamic, dynamic>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/merchant/hot',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<Map<dynamic, dynamic>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<Map<String, dynamic>>> merchantStatus(
      merchantCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<Map<dynamic, dynamic>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/merchant/status',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<Map<String, dynamic>>.fromJson(_result.data!);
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
