// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goods_manage_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _GoodsManageApis implements GoodsManageApis {
  _GoodsManageApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<GoodsManageReponseData>> getStorePage(pageIndex,
      pageLimit, statuses, storeCode, productStoreCode, draft) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'statuses': statuses,
      r'storeCode': storeCode,
      r'productStoreCode': productStoreCode,
      r'draft': draft
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GoodsManageReponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/fastevent/storePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GoodsManageReponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GoodsManageReponseData>> getAgentOnSaleStorePage(
      pageIndex,
      pageLimit,
      statuses,
      storeCode,
      draft,
      userId,
      sortType,
      sourceType,
      productStoreCodeExc,
      categoryCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'statuses': statuses,
      r'storeCode': storeCode,
      r'draft': draft,
      r'userId': userId,
      r'sortType': sortType,
      r'sourceType': sourceType,
      r'productStoreCodeExc': productStoreCodeExc,
      r'categoryCode': categoryCode
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GoodsManageReponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/fastevent/storePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GoodsManageReponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<AgentManageReponseEntityEntity>> getAgentProductMyPage(
      pageIndex,
      pageLimit,
      tagCodes,
      agentCode,
      self,
      statuses,
      productStatuses) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'tagCodes': tagCodes,
      r'agentCode': agentCode,
      r'self': self,
      r'statuses': statuses,
      r'productStatuses': productStatuses
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<AgentManageReponseEntityEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/agent/myPage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<AgentManageReponseEntityEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<ProductManageReponseEntity>> getStoreProduct(pageIndex,
      pageLimit, statuses, storeCode, sourceTypes, draft, categoryCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'statuses': statuses,
      r'storeCode': storeCode,
      r'sourceTypes': sourceTypes,
      r'draft': draft,
      r'categoryCode': categoryCode
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<ProductManageReponseEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/product/storePage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<ProductManageReponseEntity>.fromJson(_result.data!);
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
