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
  Future<ApiClientResult<dynamic>> getStorePage(
      {required pageIndex,
      required pageLimit,
      required agentCode,
      required notOnshelf,
      required statuses}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'agentCode': agentCode,
      r'notOnshelf': notOnshelf,
      r'statuses': statuses
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/myStorePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> getAgentStorePage(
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
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/agentStorePage',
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
