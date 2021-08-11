// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clerk_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _ClerkApis implements ClerkApis {
  _ClerkApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<MemberListModelEntity>> getClerkListAll(
      merchantCode, orderBy, orderValue, role, index, limit) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'orderBy': orderBy,
      r'orderValue': orderValue,
      r'role': role,
      r'index': index,
      r'limit': limit
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<MemberListModelEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/clerk/clerkList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<MemberListModelEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<MemberListModelEntity>> getClerkList(merchantCode,
      orderBy, orderValue, role, index, limit, parentUserId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'orderBy': orderBy,
      r'orderValue': orderValue,
      r'role': role,
      r'index': index,
      r'limit': limit,
      r'parentUserId': parentUserId
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<MemberListModelEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/clerk/clerkList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<MemberListModelEntity>.fromJson(_result.data!);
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
