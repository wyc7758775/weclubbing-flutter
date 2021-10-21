// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_team_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _BusinseeTeamApis implements BusinseeTeamApis {
  _BusinseeTeamApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<BusinessTeamSaleEntity>> businseeTeamSaleRepository(
      {required storeCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'storeCode': storeCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<BusinessTeamSaleEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/teamManage/team/sale',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<BusinessTeamSaleEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<BusinessTeamPartnerListEntity>>
      businseeTeamListPartnerRepository(
          {required storeCode,
          userCode,
          beginDate,
          endDate,
          orderBy,
          rank,
          searchKey}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': storeCode,
      r'userCode': userCode,
      r'beginDate': beginDate,
      r'endDate': endDate,
      r'orderBy': orderBy,
      r'rank': rank,
      r'searchKey': searchKey
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<BusinessTeamPartnerListEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/teamManage/team/listPartner',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<BusinessTeamPartnerListEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<BusinessTeamPartnerInfoEntity>>
      businseeTeamPartnerInfoRepository(
          {required storeCode, required userCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': storeCode,
      r'userCode': userCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<BusinessTeamPartnerInfoEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/teamManage/team/partnerInfo',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<BusinessTeamPartnerInfoEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<BusinessTeamProductListEntity>>
      businseeTeamListProductsRepository(
          {required storeCode, required userCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': storeCode,
      r'userCode': userCode
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<BusinessTeamProductListEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/teamManage/team/listProducts',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<BusinessTeamProductListEntity>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<BusinessTeamOrderListEntity>>
      businseeTeamListOrdersRepository(
          {required storeCode,
          required userCode,
          beginDate,
          endDate,
          isFinish}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'storeCode': storeCode,
      r'userCode': userCode,
      r'beginDate': beginDate,
      r'endDate': endDate,
      r'isFinish': isFinish
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<BusinessTeamOrderListEntity>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/order/teamManage/team/listOrders',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<BusinessTeamOrderListEntity>.fromJson(_result.data!);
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
