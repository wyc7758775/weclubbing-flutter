// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_card_details_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _MemberCardDetailsApis implements MemberCardDetailsApis {
  _MemberCardDetailsApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<MemberCardDetailsEntity>> memberCardDetailsRepository(
      userCode, vipStoreCode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'userCode': userCode,
      r'vipStoreCode': vipStoreCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<MemberCardDetailsEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/cloud/vip/system/vip/store/card/cardInfoForUser',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<MemberCardDetailsEntity>.fromJson(_result.data!);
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
