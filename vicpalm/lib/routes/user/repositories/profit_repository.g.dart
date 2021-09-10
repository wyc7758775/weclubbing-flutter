// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profit_repository.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

class _ProfitApis implements ProfitApis {
  _ProfitApis(this._dio, {this.baseUrl});

  final Dio _dio;

  String? baseUrl;

  @override
  Future<ApiClientResult<List<BankcardEntity>>> getBankcardList() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<BankcardEntity>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/bankcard/list',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<BankcardEntity>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<DefaultBankCard>> getDefaultBankcard() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<DefaultBankCard>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/bankcard/default',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<DefaultBankCard>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<bool>> personalHavePin() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<bool>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/personal/havePin',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<bool>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<bool>> personalCheckPin(pin) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'pin': pin};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<bool>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/personal/checkPin',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<bool>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<bool>> addBankCard(
      {merchantCode,
      name,
      idCard,
      bankCard,
      phone,
      isCompanyAccount,
      isDefault,
      id}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'merchantCode': merchantCode,
      r'name': name,
      r'idCard': idCard,
      r'bankCard': bankCard,
      r'phone': phone,
      r'isCompanyAccount': isCompanyAccount,
      r'isDefault': isDefault,
      r'id': id
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<bool>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/bankcard/save',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<bool>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<bool>> delBankCard({required id}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'id': id};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<bool>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/bankcard/del',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<bool>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<UnExamineInfo>> getUnreviewedList(
      {required index,
      required limit,
      pendingStatus,
      waitingStatus,
      mode,
      type,
      startTime,
      endTime,
      relationType,
      types,
      batchNums,
      statuses}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'index': index,
      r'limit': limit,
      r'pendingStatus': pendingStatus,
      r'waitingStatus': waitingStatus,
      r'mode': mode,
      r'type': type,
      r'startTime': startTime,
      r'endTime': endTime,
      r'relationType': relationType,
      r'types': types,
      r'batchNums': batchNums,
      r'statuses': statuses
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<UnExamineInfo>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/fastSettlement/userSettlements',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<UnExamineInfo>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<Map<dynamic, dynamic>>> getSum(
      {pendingStatus,
      waitingStatus,
      mode,
      type,
      startTime,
      endTime,
      relationType,
      types,
      batchNums,
      statuses}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pendingStatus': pendingStatus,
      r'waitingStatus': waitingStatus,
      r'mode': mode,
      r'type': type,
      r'startTime': startTime,
      r'endTime': endTime,
      r'relationType': relationType,
      r'types': types,
      r'batchNums': batchNums,
      r'statuses': statuses
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<Map<dynamic, dynamic>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/fastSettlement/userSettlementSum',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<Map<dynamic, dynamic>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<UserPayAllSum>> getUserPayAllSum(mode) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'mode': mode};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<UserPayAllSum>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/billout/userPayAllSum',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<UserPayAllSum>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<BillOutsResponse>> getBillList(
      {required pageIndex, required pageLimit, startTime, endTime}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'pageIndex': pageIndex,
      r'pageLimit': pageLimit,
      r'startTime': startTime,
      r'endTime': endTime
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<BillOutsResponse>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/fastSettlement/billouts',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<BillOutsResponse>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<List<UnArrivalInfo>>> getOutstandingOrderList(
      {required skip, required limit}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'skip': skip, r'limit': limit};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<List<UnArrivalInfo>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(
                    _dio.options, '/remote/settlement/getOutstandingOrderList',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<List<UnArrivalInfo>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<Map<dynamic, dynamic>>> getUserBilloutSum() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<Map<dynamic, dynamic>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/fastSettlement/userBilloutSum',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<Map<dynamic, dynamic>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<Map<dynamic, dynamic>>> userPayAll(
      {required bankCardId,
      required memo,
      required mode,
      required time}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'bankCardId': bankCardId,
      r'memo': memo,
      r'mode': mode,
      r'time': time
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<Map<dynamic, dynamic>>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/atest/billout/userPayAll',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<Map<dynamic, dynamic>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<Map<dynamic, dynamic>>> merchantPayAll(
      {required bankCardId,
      required memo,
      required mode,
      required time}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'bankCardId': bankCardId,
      r'memo': memo,
      r'mode': mode,
      r'time': time
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<Map<dynamic, dynamic>>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/atest/billout/merchantPayAll',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<Map<dynamic, dynamic>>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<IdCardInfo>> scanIdCard(
      {required imageUrl, required configure}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'imageUrl': imageUrl,
      r'configure': configure
    };
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<IdCardInfo>>(
            Options(method: 'POST', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/aliyun/scanIdcard',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value = ApiClientResult<IdCardInfo>.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ApiClientResult<Map<dynamic, dynamic>>> scanBankcard(
      {required imageUrl}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'imageUrl': imageUrl};
    final _data = <String, dynamic>{};
    final _result = await _dio.fetch<Map<String, dynamic>>(
        _setStreamType<ApiClientResult<Map<dynamic, dynamic>>>(
            Options(method: 'GET', headers: <String, dynamic>{}, extra: _extra)
                .compose(_dio.options, '/remote/aliyun/scanBankcard',
                    queryParameters: queryParameters, data: _data)
                .copyWith(baseUrl: baseUrl ?? _dio.options.baseUrl)));
    final value =
        ApiClientResult<Map<dynamic, dynamic>>.fromJson(_result.data!);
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
