// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_book_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _AddressBookApis implements AddressBookApis {
  _AddressBookApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<List<GetApplyListResponseData>>> getApplyList(
      {index,
      limit,
      required orderBy,
      required orderValue,
      tagCode,
      searchValue}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'index': index,
      r'limit': limit,
      r'orderBy': orderBy,
      r'orderValue': orderValue,
      r'tagCode': tagCode,
      r'searchValue': searchValue
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetApplyListResponseData>>>(Options(
                method: 'GET', headers: <String, dynamic>{}, extra: _extra)
            .compose(
                _dio.options, '/remote/biz/clerkusermerchantrel/getApplyList',
                queryParameters: queryParameters, data: _data)
            .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<GetApplyListResponseData>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetTagCodeResponseData>>> getTagCodeList(
      {required userId}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'userId': userId};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetTagCodeResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/remote/biz/clerkusermerchantrel/getTagCodeByUserId',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<GetTagCodeResponseData>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetCollectionListResponseData>>>
      getCollectionList(
          {skip,
          limit,
          required orderBy,
          required orderByType,
          required lng,
          required lat,
          required tagCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'skip': skip,
      r'limit': limit,
      r'orderBy': orderBy,
      r'orderByType': orderByType,
      r'lng': lng,
      r'lat': lat,
      r'tagCode': tagCode
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetCollectionListResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/biz/clerkusermerchantrel/pageList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<GetCollectionListResponseData>>.fromJson(
        _result.data!);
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
