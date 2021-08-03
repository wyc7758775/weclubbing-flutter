// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_clerk_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _CustomerClerkListModelApis implements CustomerClerkListModelApis {
  _CustomerClerkListModelApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<CustomerClerkListModelEntity>>
      getCustomerClerkListModel(
          merchantCode, orderBy, orderValue, index, limit, userId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'orderBy': orderBy,
      r'orderValue': orderValue,
      r'index': index,
      r'limit': limit,
      r'userId': userId
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CustomerClerkListModelEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/radar/clerk/clerkCustomerList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<CustomerClerkListModelEntity>.fromJson(_result.data!);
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
