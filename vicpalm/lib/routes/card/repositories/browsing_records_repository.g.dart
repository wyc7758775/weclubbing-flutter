// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'browsing_records_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _BrowsingRecordsApis implements BrowsingRecordsApis {
  _BrowsingRecordsApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<List<GetMinBrowsLoadResponseData>>> getMinBrowsLoad(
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
        _setStreamType<ApiClientResult<List<GetMinBrowsLoadResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/remote/biz/clerkbrowsingrel/getClerkCommunityList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<GetMinBrowsLoadResponseData>>.fromJson(
        _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetMinBrowsLoadResponseData>>>
      getClerkCustomerList(
          {required merchantCode,
          required index,
          required limit,
          required orderBy,
          required orderValue,
          required userId,
          keyPoint,
          startDate,
          endDate,
          searchValue}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'index': index,
      r'limit': limit,
      r'orderBy': orderBy,
      r'orderValue': orderValue,
      r'userId': userId,
      r'keyPoint': keyPoint,
      r'startDate': startDate,
      r'endDate': endDate,
      r'searchValue': searchValue
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetMinBrowsLoadResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/clerk/clerkCustomerList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<GetMinBrowsLoadResponseData>>.fromJson(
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
