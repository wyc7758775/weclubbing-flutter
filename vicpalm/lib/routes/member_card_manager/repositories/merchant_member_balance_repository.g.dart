// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_member_balance_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _MerchantMemberBalanceApis implements MerchantMemberBalanceApis {
  _MerchantMemberBalanceApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<BalanceRecordListEntity>>
      merchantMemberBalanceRepository(
          {required userCode,
          required merchantCode,
          types,
          startDate,
          required index,
          required limit}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'userCode': userCode,
      r'merchantCode': merchantCode,
      r'types': types,
      r'startDate': startDate,
      r'index': index,
      r'limit': limit
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<BalanceRecordListEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options,
                    '/order/merchantMemberBalance/listBalanceRecordByMonth',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<BalanceRecordListEntity>.fromJson(_result.data!);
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
