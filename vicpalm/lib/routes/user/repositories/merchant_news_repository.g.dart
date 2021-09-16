// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_news_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _MerchantNewsApis implements MerchantNewsApis {
  _MerchantNewsApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<List<TagResponse>>> getTagCode(
      {required merchantCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<TagResponse>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/merchant/tag/list',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<TagResponse>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<TagResponse>>> getMerchantNewTypeList(
      {required merchantCode, required tagCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'tagCode': tagCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<TagResponse>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/biz/user/merchant/news/type/list',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<TagResponse>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<TagResponse>> addNewsType(
      {required typeName, required sort}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'typeName': typeName,
      r'sort': sort
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<TagResponse>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/biz/user/merchant/news/type/def/add',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<TagResponse>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> delNewsType({required id}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'id': id};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/biz/user/merchant/news/type/def/del',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<TagResponse>> editNewsType(
      {required id, required typeName, required sort}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'id': id,
      r'typeName': typeName,
      r'sort': sort
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<TagResponse>>(Options(
                method: 'POST', headers: <String, dynamic>{}, extra: _extra)
            .compose(
                _dio.options, '/remote/biz/user/merchant/news/type/def/edit',
                queryParameters: queryParameters, data: _data)
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<TagResponse>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GoodsManageReponseData>> getStorePage(
      {required pageIndex,
      required pageLimit,
      required statuses,
      required storeCode,
      required productStatus,
      required excludedTypeCodes}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'statuses': statuses,
      r'storeCode': storeCode,
      r'productStatus': productStatus,
      r'excludedTypeCodes': excludedTypeCodes
    };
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
  Future<ApiClientResult<dynamic>> addNews(
      {required type,
      required typeName,
      required description,
      required clerk,
      required merchantCode,
      required json,
      eventList,
      syncToBranch}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'type': type,
      r'typeName': typeName,
      r'description': description,
      r'clerk': clerk,
      r'merchantCode': merchantCode,
      r'json': json,
      r'eventList': eventList,
      r'syncToBranch': syncToBranch
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/merchant/news/add',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<ConvertImage>> convertImageInfo(
      {required srcUri}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'srcUri': srcUri};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<ConvertImage>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/convert/image/info',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<ConvertImage>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<bool>> scanImageFlag(
      {required imageUrl, required lv}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'imageUrl': imageUrl, r'lv': lv};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<bool>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/aliyun/scanImageFlag',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<bool>.fromJson(_result.data!);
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
