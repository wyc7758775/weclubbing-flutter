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
  Future<ApiClientResult<List<GetMyCardResponseData>>> getMyCardList(tagCode,
      orderBy, styleType, role, skip, limit, keyword, filter, level) async {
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
      r'level': level
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetMyCardResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/order/biz/user/merchant/clerk/mine/listByFilter',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<GetMyCardResponseData>>.fromJson(_result.data!);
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
