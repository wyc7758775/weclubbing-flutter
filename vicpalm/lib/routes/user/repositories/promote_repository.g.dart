// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promote_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _PromoteApis implements PromoteApis {
  _PromoteApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<GetPersonalCertResponseData>> getPersonalCert(
      {required type}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'type': type};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetPersonalCertResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/personal/cert/find',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetPersonalCertResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetSettlementSumResponseData>> getSettlementSum(
      {required model}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'model': model};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetSettlementSumResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/settlement/sum',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetSettlementSumResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetMerchantBankCardResponseData>>
      getMerchantBankCard() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetMerchantBankCardResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/bankcard/merchantBankCard',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<GetMerchantBankCardResponseData>.fromJson(
        _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetIncomePageResponseData>>> getIncomePage(
      {required index,
      required limit,
      timeType,
      status,
      startTime,
      endTime}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'index': index,
      r'limit': limit,
      r'timeType': timeType,
      r'status': status,
      r'startTime': startTime,
      r'endTime': endTime
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetIncomePageResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/income/page/list',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<GetIncomePageResponseData>>.fromJson(
        _result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetIncomeCountResponseData>> getIncomeCount(
      {required status, required startTime, required endTime}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'status': status,
      r'startTime': startTime,
      r'endTime': endTime
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetIncomeCountResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/biz/user/income/count',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetIncomeCountResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<GetCertListResponseData>>> getCertList() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<GetCertListResponseData>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/personal/cert/list',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<List<GetCertListResponseData>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<GetCountCreditCodeResponseData>> getCountCreditCode(
      {required creditCode}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'creditCode': creditCode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<GetCountCreditCodeResponseData>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/personal/cert/countCreditCode',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<GetCountCreditCodeResponseData>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<CertSaveResponseEntity>> certSave(
      {required items, required licenseAndBank}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'items': items,
      r'licenseAndBank': licenseAndBank
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<CertSaveResponseEntity>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/personal/cert/saves',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<CertSaveResponseEntity>.fromJson(_result.data!);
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
