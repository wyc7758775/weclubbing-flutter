// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delegate_manage_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _DelegateManageApis implements DelegateManageApis {
  _DelegateManageApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<DelegateResponse>> getStorePage(
      {required pageIndex,
      required pageLimit,
      required agentCode,
      notOnshelf,
      statuses}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'agentCode': agentCode,
      r'notOnshelf': notOnshelf,
      r'statuses': statuses
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<DelegateResponse>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/myStorePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<DelegateResponse>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<DelegateResponse>> getAgentStorePage(
      {required pageIndex,
      required pageLimit,
      required storeCode,
      statuses}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'storeCode': storeCode,
      r'statuses': statuses
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<DelegateResponse>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/agentStorePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<DelegateResponse>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<ProxyRecord>> getMyPage(
      {required pageIndex,
      required pageLimit,
      storeCode,
      agentCode,
      statuses,
      productStatuses}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'storeCode': storeCode,
      r'agentCode': agentCode,
      r'statuses': statuses,
      r'productStatuses': productStatuses
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<ProxyRecord>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/myPage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<ProxyRecord>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<ProxyRecord>> getAgentPage(
      {required pageIndex,
      required pageLimit,
      productCode,
      storeCode,
      agentCode,
      statuses,
      productStatuses}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'productCode': productCode,
      r'storeCode': storeCode,
      r'agentCode': agentCode,
      r'statuses': statuses,
      r'productStatuses': productStatuses
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<ProxyRecord>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/agentPage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<ProxyRecord>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> agentAllCancel(
      {required storeCode, required agentCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': storeCode,
      r'agentCode': agentCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agentall/cancel',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> agentAllSave(
      {required storeCode, required agentCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': storeCode,
      r'agentCode': agentCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agentall/save',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> cancelAll(
      {required storeCode, required agentCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': storeCode,
      r'agentCode': agentCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/cancelAll',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> rejectAll(
      {required storeCode, required agentCode, required cancelAll}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': storeCode,
      r'agentCode': agentCode,
      r'cancelAll': cancelAll
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/rejectAll',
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
