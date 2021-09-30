// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_card_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _MyCardApis implements MyCardApis {
  _MyCardApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<List<CardInfoResponseData>>> getMyCardList(
      {tagCode,
      orderBy,
      styleType,
      role,
      skip,
      limit,
      keyword,
      filter,
      level,
      app}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'tagCode': tagCode,
      r'orderBy': orderBy,
      r'styleType': styleType,
      r'role': role,
      r'skip': skip,
      r'limit': limit,
      r'keyword': keyword,
      r'filter': filter,
      r'level': level,
      r'app': app
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<CardInfoResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/remote/biz/user/merchant/clerk/mine/listByFilter',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<CardInfoResponseData>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetCardLiveResponseData>>> getCardLive(
      {required userId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'userId': userId};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetCardLiveResponseData>>>(Options(
                method: 'GET', headers: <String, dynamic>{}, extra: _extra)
            .compose(
                _dio.options, '/remote/merchantClerkLive/getLiveMerchantList',
                queryParameters: queryParameters, data: _data)
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<GetCardLiveResponseData>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetMyCardEliteResponseEntity>> getMyCardElite(
      {required merchantCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetMyCardEliteResponseEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/biz/user/merchant/clerk/user/count',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetMyCardEliteResponseEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetMyCardInfoResponseData>> getMyCardInfo(
      {required merchantCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'merchantCode': merchantCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetMyCardInfoResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/biz/user/merchant/clerk/mine/info',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetMyCardInfoResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> editMyCardInfo(
      {required merchantCode,
      required name,
      phone,
      email,
      addr,
      sex,
      headimg,
      position,
      qq,
      wx,
      userId,
      videoUrl,
      voiceUrl,
      albumUrl,
      signature,
      styleId,
      styleType,
      pendantUrl,
      bgskinUrl,
      clerkskinUrl,
      boxUrl,
      imgUrl,
      bgmUrl,
      videoDesc,
      useStyle}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'name': name,
      r'phone': phone,
      r'email': email,
      r'addr': addr,
      r'sex': sex,
      r'headimg': headimg,
      r'position': position,
      r'qq': qq,
      r'wx': wx,
      r'userId': userId,
      r'videoUrl': videoUrl,
      r'voiceUrl': voiceUrl,
      r'albumUrl': albumUrl,
      r'signature': signature,
      r'styleId': styleId,
      r'styleType': styleType,
      r'pendantUrl': pendantUrl,
      r'bgskinUrl': bgskinUrl,
      r'clerkskinUrl': clerkskinUrl,
      r'boxUrl': boxUrl,
      r'imgUrl': imgUrl,
      r'bgmUrl': bgmUrl,
      r'videoDesc': videoDesc,
      r'useStyle': useStyle
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/biz/user/merchant/clerk/mine/info',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<dynamic>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CardInfoResponseData>> getOtherCardInfo(
      {required id}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'id': id};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CardInfoResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/merchant/clerk/info',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<CardInfoResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetCardSignatureListResponseData>>
      getCardSignatureList() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetCardSignatureListResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/biz/user/clerk/template/list/mine',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<GetCardSignatureListResponseData>.fromJson(
        _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<DelCardSignatureResponseEntity>> delCardSignature(
      {required id}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'id': id};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<DelCardSignatureResponseEntity>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/clerk/template/del',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<DelCardSignatureResponseEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<AddCardSignatureResponseEntity>> addCardSignature(
      {required clerkId,
      required content,
      required title,
      required url}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'clerkId': clerkId,
      r'content': content,
      r'title': title,
      r'url': url
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<AddCardSignatureResponseEntity>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/clerk/template/add',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<AddCardSignatureResponseEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetBrowseByClerkIdResponseData>>>
      getBrowseByClerkId({required clerkId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'clerkId': clerkId};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetBrowseByClerkIdResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/remote/biz/clerkbrowsingrel/getRecordsByClerkId',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<GetBrowseByClerkIdResponseData>>.fromJson(
            _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetUserShareResponseData>> getUserShare(
      {required id}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'id': id};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetUserShareResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/usershare/get',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetUserShareResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetCardMallGoodsListResponseData>>
      getFasteventInrewardPage(
          {required page,
          required storeCode,
          productStoreCode,
          excludedProductTypeCodes,
          statuses,
          categoryCode,
          hidden,
          sortOrder,
          sortType,
          keyword}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'page': page,
      r'storeCode': storeCode,
      r'productStoreCode': productStoreCode,
      r'excludedProductTypeCodes': excludedProductTypeCodes,
      r'statuses': statuses,
      r'categoryCode': categoryCode,
      r'hidden': hidden,
      r'sortOrder': sortOrder,
      r'sortType': sortType,
      r'keyword': keyword
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetCardMallGoodsListResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/fastevent/inrewardPage',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<GetCardMallGoodsListResponseData>.fromJson(
        _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetStyleAllResponseData>>> getStyleAll() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetStyleAllResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/clerk/style/getStyleAll',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<GetStyleAllResponseData>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetClerkTagCodeListResponseData>>>
      getClerkTagCodeList({required userId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'userId': userId};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetClerkTagCodeListResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/remote/biz/user/merchant/clerk/getClerkTagCodeList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<GetClerkTagCodeListResponseData>>.fromJson(
            _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<dynamic>> delClerk(
      {required id, required merchantCode, userId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'id': id,
      r'merchantCode': merchantCode,
      r'userId': userId
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<dynamic>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/merchant/clerk/del',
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
