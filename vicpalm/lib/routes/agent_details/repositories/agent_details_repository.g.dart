// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent_details_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _AgentDetailsApis implements AgentDetailsApis {
  _AgentDetailsApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<AgentDetailsDataEntity>> getAgentDetailsRepository(
      merchantCode, userId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'userId': userId
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<AgentDetailsDataEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/merchant/data/overView',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<AgentDetailsDataEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GoodsAnalysisListEntity>> getAgentEventListRepository(
      merchantCode,
      merchant_type,
      code_type,
      index,
      limit,
      orderBy,
      orderValue) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'merchant_type': merchant_type,
      r'code_type': code_type,
      r'index': index,
      r'limit': limit,
      r'orderBy': orderBy,
      r'orderValue': orderValue
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GoodsAnalysisListEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/merchant/eventList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GoodsAnalysisListEntity>.fromJson(_result.data!);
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
