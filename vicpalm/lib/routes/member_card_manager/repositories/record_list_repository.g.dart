// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_list_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _RecordListApis implements RecordListApis {
  _RecordListApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<RecordListEntity>> recordListRepository(
      {required userCode,
      required storeCode,
      required requestType,
      required type,
      required operation,
      required startTime,
      required endTime,
      required index,
      required limit}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'userCode': userCode,
      r'storeCode': storeCode,
      r'requestType': requestType,
      r'type': type,
      r'operation': operation,
      r'startTime': startTime,
      r'endTime': endTime,
      r'index': index,
      r'limit': limit
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<RecordListEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/cloud/vip/system/vip/system/getOneVipUserHistory',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<RecordListEntity>.fromJson(_result.data!);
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
