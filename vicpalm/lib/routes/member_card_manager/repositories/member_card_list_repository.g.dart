// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_card_list_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _MemberCardListApis implements MemberCardListApis {
  _MemberCardListApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<MemberCardListEntity>> memberCardListRepository(
      {required userCode, required index, required limit, filter}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'userCode': userCode,
      r'index': index,
      r'limit': limit,
      r'filter': filter
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<MemberCardListEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/cloud/vip/system/vip/store/card/pageListForUser',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<MemberCardListEntity>.fromJson(_result.data!);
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
