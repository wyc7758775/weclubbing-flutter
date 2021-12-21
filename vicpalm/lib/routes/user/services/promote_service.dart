import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/promote_api.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_cert_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_count_credit_code_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_count_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_page_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_merchant_bank_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_settlement_sum_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_expire_mine_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_manage_all_data_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_promoter_relation_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_city_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_lower_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_lower_team_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_tag_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/qualification_and_identity_certification_entity.dart';

/// 我的推广相关服务
mixin PromoteService {
  /// ----------
  /// 成为推广员
  /// ----------

  /// 新增推广员关系,用户扫个人代理
  ///
  /// * 参数
  ///
  /// * [ownerId] 类型: [String], 选填, 个人代理ID(三选一)
  /// * [ownerPhone] 类型: [String], 选填, 个人代理手机(三选一)
  /// * [ownerCode] 类型: [String], 选填, 个人代理推广码(三选一)
  ///
  /// * [showLoading] 类型: bool, 选填, 是否显示loading
  ///
  Future<bool?> createPromoter({
    String? ownerId,
    String? ownerPhone,
    String? ownerCode,
    bool? showLoading = true,
  }) async {
    try {
      final _result = await ApiClient().postResult<bool>(
        path: PromoteApi.createPromoterApi,
        showLoading: showLoading ?? false,
        showErrorToast: true,
        query: <String, dynamic>{
          "ownerId": ownerId,
          "ownerPhone": ownerPhone,
          "ownerCode": ownerCode,
        },
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'createPromoter',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// ----------
  /// 收益提现
  /// ----------

  /// 获取用户金额
  /// * [model] 类型: String, 选填, model
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<GetSettlementSumResponseData?> getSettlementSum({
    String? model,
    bool? loading,
  }) async {
    // try {
    //   final _result = await _promoteRepository.getSettlementSum(
    //     model: model,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getSettlementSum',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    // final _result = await HttpControl().get<GetSettlementSumResponseData>(
    //   PromoteApi.getSettlementSum,
    //   data: {"model": model},
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }

    try {
      final _result = await ApiClient().getResult<GetSettlementSumResponseData>(
        path: PromoteApi.getSettlementSum,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "model": model,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getSettlementSum',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取资质和实名认证
  ///
  /// 说明：xxx
  ///
  /// 参数：
  ///
  /// * [type] - 类型: [String] - 选填, 类型(idCard: 身份证, license: 资质认证)
  /// * [loading] 类型: bool, 选填, 是否显示loading
  ///
  /// 结果：
  ///
  /// * [QualificationAndIdentityCertificationEntity] - null xxx
  /// * [QualificationAndIdentityCertificationEntity] - null xxx
  ///
  Future<CertificationEntity?> getCertification({
    bool? loading = false,
  }) async {
    final CertificationEntity _certificationEntity = CertificationEntity();

    // try {
    //   await Future.wait([
    //     _promoteRepository.getPersonalCert(type: "idCard"),
    //     _promoteRepository.getPersonalCert(type: "license"),
    //   ]).then((value) {
    //     final idCard = value[0];
    //     final license = value[1];
    //
    //     if (idCard.isDataValid) {
    //       _qualificationAndIdentityCertificationEntity.idCardCertification =
    //           idCard.data;
    //     }
    //     if (license.isDataValid) {
    //       _qualificationAndIdentityCertificationEntity.licenseCertification =
    //           license.data;
    //     }
    //   });
    //
    //   return _qualificationAndIdentityCertificationEntity;
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getQualificationAndIdentityCertification',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    // await Future.wait([
    //   HttpControl().get<GetPersonalCertResponseData>(
    //     PromoteApi.getPersonalCert,
    //     data: {"type": "idCard"},
    //     loading: loading,
    //   ),
    //   HttpControl().get<GetPersonalCertResponseData>(
    //     PromoteApi.getPersonalCert,
    //     data: {"type": "license"},
    //     loading: loading,
    //   ),
    // ]).then((value) {
    //   final idCard = value[0];
    //   final license = value[1];
    //
    //   if (idCard != null) {
    //     _qualificationAndIdentityCertificationEntity.idCardCertification =
    //         idCard;
    //   }
    //
    //   if (license != null) {
    //     _qualificationAndIdentityCertificationEntity.licenseCertification =
    //         license;
    //   }
    // });
    //
    // return _qualificationAndIdentityCertificationEntity;

    try {
      await Future.wait([
        ApiClient().getResult<GetPersonalCertResponseData>(
          path: PromoteApi.getPersonalCert,
          query: <String, String>{"type": "idCard"},
          showLoading: loading ?? false,
        ),
        ApiClient().getResult<GetPersonalCertResponseData>(
          path: PromoteApi.getPersonalCert,
          query: <String, String>{"type": "license"},
          showLoading: loading ?? false,
        ),
      ]).then((value) {
        final idCard = value[0];
        final license = value[1];

        if (idCard.data != null) {
          _certificationEntity.idCardCertification = idCard.data;
        }

        if (license.data != null) {
          _certificationEntity.licenseCertification = license.data;
        }
      });

      return _certificationEntity;
    } catch (error, stackTrace) {
      Logger().debug(
        'getQualificationAndIdentityCertification',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取对公银行卡
  /// * [loading] 类型: bool, 选填,  是否显示loading
  Future<GetMerchantBankCardResponseData?> getMerchantBankCard({
    bool? loading,
  }) async {
    // try {
    //   final _result = await _promoteRepository.getMerchantBankCard();
    //
    //   if (_result.isDataValid) {
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getMerchantBankCard',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    // final _result = await HttpControl().get<GetMerchantBankCardResponseData>(
    //   PromoteApi.getMerchantBankCard,
    //   loading: loading,
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }

    try {
      final _result =
          await ApiClient().getResult<GetMerchantBankCardResponseData>(
        path: PromoteApi.getMerchantBankCard,
        showLoading: loading ?? false,
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantBankCard',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取待收入列表
  /// * [index] 类型: int, 必填, 第几页
  /// * [limit] 类型: int, 必填, 每页多少条
  /// * [timeType] 类型: String, 选填, 时间类型(timeST/timeIT/timeET)
  /// * [status] 类型: String, 选填, 分润状态(-1待分润/1已分润)
  /// * [startTime] 类型: String, 选填, 过滤字符串
  /// * [endTime] 类型: String, 选填, 过滤字符串
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<List<GetIncomePageResponseData>?> getIncomePage({
    int limit = 10,
    int index = 1,
    String? startTime,
    String? endTime,
    String status = "1",
    String timeType = "timeST",
    bool? loading = false,
  }) async {
    // try {
    //   final _result = await _promoteRepository.getIncomePage(
    //     limit: limit,
    //     index: index,
    //     startTime: startTime,
    //     endTime: endTime,
    //     status: status,
    //     timeType: timeType,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getIncomePage',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    // final _result = await HttpControl().get<List<GetIncomePageResponseData>>(
    //   PromoteApi.getIncomePage,
    //   data: {
    //     "index": index,
    //     "limit": limit,
    //     "timeType": timeType,
    //     "status": status,
    //     "startTime": startTime,
    //     "endTime": endTime,
    //   },
    //   loading: loading,
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }

    try {
      final _result =
          await ApiClient().getResult<List<GetIncomePageResponseData>>(
        path: PromoteApi.getIncomePage,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "index": index,
          "limit": limit,
          "timeType": timeType,
          "status": status,
          "startTime": startTime,
          "endTime": endTime,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getIncomePage',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取收入统计
  /// * [status] 类型: String, 选填, 分润状态(-1待分润/1已分润)
  /// * [startTime] 类型: String, 选填, 过滤字符串
  /// * [endTime] 类型: String, 选填, 过滤字符串
  Future<GetIncomeCountResponseData?> getIncomeCount({
    String? startTime,
    String? endTime,
    String? status,
    bool? loading,
  }) async {
    // try {
    //   final _result = await _promoteRepository.getIncomeCount(
    //     status: status,
    //     startTime: startTime,
    //     endTime: endTime,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getIncomeCount',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    // final _result = await HttpControl().get<GetIncomeCountResponseData>(
    //   PromoteApi.getIncomeCount,
    //   data: {
    //     "status": status,
    //     "startTime": startTime,
    //     "endTime": endTime,
    //   },
    //   loading: loading,
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }

    try {
      final _result = await ApiClient().getResult<GetIncomeCountResponseData>(
        path: PromoteApi.getIncomeCount,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "status": status,
          "startTime": startTime,
          "endTime": endTime,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getIncomeCount',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户验证清单
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<List<GetCertListResponseData>?> getCertList({
    bool? loading,
  }) async {
    // try {
    //   final _result = await _promoteRepository.getCertList();
    //
    //   if (_result.isDataValid) {
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getCertList',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    // final _result = await HttpControl().get<List<GetCertListResponseData>>(
    //   PromoteApi.getCertList,
    //   loading: loading,
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }

    try {
      final _result =
          await ApiClient().getResult<List<GetCertListResponseData>>(
        path: PromoteApi.getCertList,
        showLoading: loading ?? false,
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCertList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取统计信用号绑定次数
  /// * [creditCode] 类型: String, 必填, 统一信用代码
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<GetCountCreditCodeResponseData?> getCountCreditCode({
    required String creditCode,
    bool? loading,
  }) async {
    // try {
    //   final _result =
    //       await _promoteRepository.getCountCreditCode(creditCode: creditCode);
    //
    //   if (_result.isDataValid) {
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'countCreditCode',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    // final _result = await HttpControl().get<GetCountCreditCodeResponseData>(
    //   PromoteApi.getCountCreditCode,
    //   data: {"creditCode": creditCode},
    //   loading: loading,
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }

    try {
      final _result =
          await ApiClient().getResult<GetCountCreditCodeResponseData>(
        path: PromoteApi.getCountCreditCode,
        showLoading: loading ?? false,
        query: <String, String>{
          "creditCode": creditCode,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'countCreditCode',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 上传认证信息
  /// * [items] 类型: String, 必填, 修改字段 /idCard/license/licenseAndBank
  /// * [licenseAndBank] 类型: String, 必填, 营业执照与对公银行卡
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<ApiClientResult<Map<String, dynamic>>?> certSave({
    required String items,
    required String licenseAndBank,
    bool? loading,
  }) async {
    // try {
    //   final _result = await _promoteRepository.certSave(
    //     items: items,
    //     licenseAndBank: licenseAndBank,
    //   );
    //
    //   return _result;
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'certSave',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }
    // final _result = await HttpControl().post<ResultInfo>(
    //   PromoteApi.certSave,
    //   data: {
    //     "items": items,
    //     "licenseAndBank": licenseAndBank,
    //   },
    //   loading: loading,
    // );
    //
    // return _result;

    try {
      final _result = await ApiClient().postResult<Map<String, dynamic>>(
        path: PromoteApi.certSave,
        showLoading: loading ?? false,
        query: <String, String>{
          "items": items,
          "licenseAndBank": licenseAndBank,
        },
      );

      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'certSave',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// ----------
  /// 推广管理
  /// ----------

  ///  获取推广管理总数据
  ///  * [userId] 类型: String, 必填, 用户id
  Future<GetManageAllDataResponseEntity?> getManageAllData({
    required String userId,
  }) async {
    final GetManageAllDataResponseEntity _allData =
        GetManageAllDataResponseEntity();
    // try {
    //   await Future.wait([
    //     _promoteRepository.getAgentPartnerStatus(),
    //     _promoteRepository.getPromoterRelationCityList(userId: userId),
    //     _promoteRepository.getPromoterRelationUserInfo(userId: userId),
    //     _promoteRepository.getPromoterRelationTagList(userId: userId),
    //     _promoteRepository.getPromoterRelationMerchantCount(userId: userId),
    //   ]).then((value) {
    //     final _status =
    //         value[0] as ApiClientResult<GetAgentPartnerStatusResponseData>;
    //     final _cityList = value[1]
    //         as ApiClientResult<List<GetPromoterRelationCityListResponseData>>;
    //     final _userInfo = value[2]
    //         as ApiClientResult<GetPromoterRelationUserInfoResponseData>;
    //     final _tagList = value[3]
    //         as ApiClientResult<List<GetPromoterRelationTagListResponseData>>;
    //     final _merchantCount = value[4];
    //
    //     if (_status.isDataValid) {
    //       _allData.agentPartnerStatus = _status.data;
    //     }
    //     if (_cityList.isDataValid) {
    //       _allData.promoterRelationCityList = _cityList.data;
    //     }
    //     if (_userInfo.isDataValid) {
    //       _allData.promoterRelationUserInfo = _userInfo.data;
    //     }
    //     if (_tagList.isDataValid) {
    //       _allData.promoterRelationTagList = _tagList.data;
    //     }
    //     if (_merchantCount.isDataValid) {
    //       _allData.promoterRelationMerchantCount =
    //           (_merchantCount.data ?? 0) as int;
    //     }
    //   });
    //
    //   return _allData;
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getManageAllData',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    // await Future.wait([
    //   HttpControl().get<GetAgentPartnerStatusResponseData>(
    //     PromoteApi.getAgentPartnerStatus,
    //     loading: false,
    //   ),
    //   HttpControl().get<List<GetPromoterRelationCityListResponseData>>(
    //     PromoteApi.getPromoterRelationCityList,
    //     data: {"userId": userId},
    //     loading: false,
    //   ),
    //   HttpControl().get<GetPromoterRelationUserInfoResponseData>(
    //     PromoteApi.getPromoterRelationUserInfo,
    //     data: {"userId": userId},
    //     loading: false,
    //   ),
    //   HttpControl().get<List<GetPromoterRelationTagListResponseData>>(
    //     PromoteApi.getPromoterRelationTagList,
    //     data: {"userId": userId},
    //     loading: false,
    //   ),
    //   HttpControl().get<ResultInfo>(
    //     PromoteApi.getPromoterRelationMerchantCount,
    //     data: {"userId": userId},
    //     loading: false,
    //   ),
    // ]).then((value) {
    //   final _status = value[0];
    //   final _cityList = value[1];
    //   final _userInfo = value[2];
    //   final _tagList = value[3];
    //   final _merchantCount = value[4] as ResultInfo;
    //
    //   if (_status != null) {
    //     _allData.agentPartnerStatus =
    //         _status as GetAgentPartnerStatusResponseData;
    //   }
    //   if (_cityList != null) {
    //     _allData.promoterRelationCityList =
    //         _cityList as List<GetPromoterRelationCityListResponseData>;
    //   }
    //   if (_userInfo != null) {
    //     _allData.promoterRelationUserInfo =
    //         _userInfo as GetPromoterRelationUserInfoResponseData;
    //   }
    //   if (_tagList != null) {
    //     _allData.promoterRelationTagList =
    //         _tagList as List<GetPromoterRelationTagListResponseData>;
    //   }
    //
    //   _allData.promoterRelationMerchantCount = _merchantCount.data as int;
    // });
    //
    // return _allData;

    try {
      await Future.wait([
        ApiClient().getResult<GetAgentPartnerStatusResponseData>(
          path: PromoteApi.getAgentPartnerStatus,
          showLoading: false,
        ),
        ApiClient().getResult<List<GetPromoterRelationCityListResponseData>>(
          path: PromoteApi.getPromoterRelationCityList,
          query: <String, String>{"userId": userId},
          showLoading: false,
        ),
        ApiClient().getResult<GetPromoterRelationUserInfoResponseData>(
          path: PromoteApi.getPromoterRelationUserInfo,
          query: <String, String>{"userId": userId},
          showLoading: false,
        ),
        ApiClient().getResult<List<GetPromoterRelationTagListResponseData>>(
          path: PromoteApi.getPromoterRelationTagList,
          query: <String, String>{"userId": userId},
          showLoading: false,
        ),
        ApiClient().getResult<ApiClientResult>(
          path: PromoteApi.getPromoterRelationMerchantCount,
          query: <String, String>{"userId": userId},
          showLoading: false,
        ),
      ]).then((value) {
        final _status = value[0];
        final _cityList = value[1];
        final _userInfo = value[2];
        final _tagList = value[3];
        final _merchantCount = value[4];

        if (_status.data != null) {
          _allData.agentPartnerStatus =
              _status.data as GetAgentPartnerStatusResponseData;
        }
        if (_cityList.data != null) {
          _allData.promoterRelationCityList =
              _cityList.data as List<GetPromoterRelationCityListResponseData>;
        }
        if (_userInfo.data != null) {
          _allData.promoterRelationUserInfo =
              _userInfo.data as GetPromoterRelationUserInfoResponseData;
        }
        if (_tagList.data != null) {
          _allData.promoterRelationTagList =
              _tagList.data as List<GetPromoterRelationTagListResponseData>;
        }

        if (_merchantCount.data != null) {
          _allData.promoterRelationMerchantCount = _merchantCount.data as int;
        }
      });

      return _allData;
    } catch (error, stackTrace) {
      Logger().debug(
        'getManageAllData',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取我的个人代理信息
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  Future<GetAgentPartnerStatusResponseData?> getAgentPartnerStatus({
    required String userId,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<GetAgentPartnerStatusResponseData>(
        path: PromoteApi.getAgentPartnerStatus,
        showLoading: false,
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAgentPartnerStatus',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取推广人城市列表
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  Future<List<GetPromoterRelationCityListResponseData>?>
      getPromoterRelationCityList({
    required String userId,
  }) async {
    try {
      final _result = await ApiClient()
          .getResult<List<GetPromoterRelationCityListResponseData>>(
        path: PromoteApi.getPromoterRelationCityList,
        query: <String, String>{
          "userId": userId,
        },
        showLoading: false,
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getPromoterRelationCityList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户统计信息
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  Future<GetPromoterRelationUserInfoResponseData?> getPromoterRelationUserInfo({
    required String userId,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<GetPromoterRelationUserInfoResponseData>(
        path: PromoteApi.getPromoterRelationUserInfo,
        query: <String, String>{
          "userId": userId,
        },
        showLoading: false,
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAgentPartnerStatus',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户推广企业列表
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  Future<List<GetPromoterRelationTagListResponseData>?>
      getPromoterRelationTagList({
    required String userId,
  }) async {
    try {
      final _result = await ApiClient()
          .getResult<List<GetPromoterRelationTagListResponseData>>(
        path: PromoteApi.getPromoterRelationTagList,
        query: <String, String>{
          "userId": userId,
        },
        showLoading: false,
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAgentPartnerStatus',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户已推广的分类
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  Future<int?> getPromoterRelationMerchantCount({
    required String userId,
  }) async {
    try {
      final _result = await ApiClient().getResult<int>(
        path: PromoteApi.getPromoterRelationMerchantCount,
        query: <String, String>{
          "userId": userId,
        },
        showLoading: false,
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAgentPartnerStatus',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户推广企业列表 测试: userId:99
  ///
  /// * 参数
  ///
  /// * [userId] 类型: String, 必填, 用户id
  /// * [skip] 类型: int, 必填, 跳过多少条
  /// * [limit] 类型: int, 必填, 每页多少条
  /// * [startDT] 类型: String, 选填, 开始时间20190801
  /// * [endDT] 类型: String, 选填, 结束时间20190801
  /// * [merchantCityId] 类型: String, 选填, 城市id
  /// * [tagCode] 类型: String, 选填, 行业编码
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  ///
  Future<List<GetPromoterRelationListData>?> getPromoterRelationMerchantList({
    required String userId,
    required int skip,
    required int limit,
    String? startDT,
    String? endDT,
    String? merchantCityId,
    String? tagCode,
    bool loading = false,
  }) async {
    // try {
    //   final _result = await _promoteRepository.getPromoterRelationMerchantList(
    //     userId: userId,
    //     skip: skip,
    //     limit: limit,
    //     startDT: startDT,
    //     endDT: endDT,
    //     merchantCityId: merchantCityId,
    //     tagCode: tagCode,
    //   );
    //
    //   if (_result.isDataValid) {
    //     return _result.data;
    //   }
    // } catch (error, stackTrace) {
    //   Logger().debug(
    //     'getPromoterRelationMerchantList',
    //     error: error,
    //     stackTrace: stackTrace,
    //   );
    // }

    // final _result = await HttpControl()
    //     .get<List<GetPromoterRelationMerchantListResponseData>>(
    //   PromoteApi.getPromoterRelationMerchantList,
    //   data: {
    //     "userId": userId,
    //     "skip": skip,
    //     "limit": limit,
    //     "startDT": startDT,
    //     "endDT": endDT,
    //     "merchantCityId": merchantCityId,
    //     "tagCode": tagCode,
    //   },
    //   loading: loading,
    // );
    //
    // if (_result != null) {
    //   return _result;
    // }

    try {
      final _result =
          await ApiClient().getResult<List<GetPromoterRelationListData>>(
        path: PromoteApi.getPromoterRelationMerchantList,
        showLoading: loading,
        query: <String, dynamic>{
          "userId": userId,
          "skip": skip,
          "limit": limit,
          "startDT": startDT,
          "endDT": endDT,
          "merchantCityId": merchantCityId,
          "tagCode": tagCode,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getPromoterRelationMerchantList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取我推广已到期的店
  /// 过期企业管理
  ///
  /// * 参数
  ///
  /// * [skip] 类型: [String], 必填, 从第x条开始
  /// * [limit] 类型: [String], 必填, x条/页
  /// * [merchantCityId] 类型: [String], 选填, 推广城市ID(默认所有城市)
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  ///
  Future<GetExpireMineResponseData?> getExpireMine({
    required String skip,
    required String limit,
    String? merchantCityId,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().getResult<GetExpireMineResponseData>(
        path: PromoteApi.getExpireMineUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "skip": skip,
          "limit": limit,
          "merchantCityId": merchantCityId,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getExpireMine',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// ******************
  /// 代理团队
  /// ******************

  /// 获取用户团队统计信息
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<GetUserTeamInfoResponseData?> getUserTeamInfo({
    required String userId,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().getResult<GetUserTeamInfoResponseData>(
        path: PromoteApi.getUserTeamInfoUrl,
        showLoading: loading ?? false,
        query: <String, String>{
          "userId": userId,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserTeamInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户的团队数量(个人代理,推广员)
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<int?> getUserTeamCount({
    required String userId,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().getResult<int>(
        path: PromoteApi.getUserTeamCountUrl,
        showLoading: loading ?? false,
        query: <String, String>{
          "userId": userId,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserTeamCount',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户团队列表(个人代理,推广员)
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  /// * [skip] 类型: [int], 必填, 跳过多少条
  /// * [limit] 类型: [int], 必填, 每页多少条
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  ///
  Future<List<GetUserTeamListResponseData>?> getUserTeamList({
    required String userId,
    required int skip,
    required int limit,
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<GetUserTeamListResponseData>>(
        path: PromoteApi.getUserTeamListUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "userId": userId,
          "skip": skip,
          "limit": limit,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserTeamList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// ********************
  /// 代理人/推广员详情
  /// ********************

  /// 获取下级用户团队统计信息
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  /// * [lowerId] 类型: [String], 必填, 下级id
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<GetUserLowerInfoResponseData?> getUserLowerInfo({
    required String userId,
    required String lowerId,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().getResult<GetUserLowerInfoResponseData>(
        path: PromoteApi.getUserLowerInfoUrl,
        showLoading: loading ?? false,
        query: <String, String>{
          "userId": userId,
          "lowerId": lowerId,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserLowerInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户推广的分类
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<List<GetUserTagListResponseData>?> getUserTagList({
    required String userId,
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<GetUserTagListResponseData>>(
        path: PromoteApi.getUserTagListUrl,
        showLoading: loading ?? false,
        query: <String, String>{
          "userId": userId,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserTagList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户已推广的城市
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<List<GetUserCityListResponseData>?> getUserCityList({
    required String userId,
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<GetUserCityListResponseData>>(
        path: PromoteApi.getUserCityListUrl,
        showLoading: loading ?? false,
        query: <String, String>{
          "userId": userId,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserCityList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取用户推广企业列表
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<int?> getUserMerchantCount({
    required String userId,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().getResult<int>(
        path: PromoteApi.getUserMerchantCountUrl,
        showLoading: loading ?? false,
        query: <String, String>{
          "userId": userId,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserMerchantCount',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取下级用户的团队数量(个人代理,推广员)
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  /// * [lowerId] 类型: [String], 必填, 下级id
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<int?> getUserLowerTeamCount({
    required String userId,
    required String lowerId,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().getResult<int>(
        path: PromoteApi.getUserLowerTeamCountUrl,
        showLoading: loading ?? false,
        query: <String, String>{
          "userId": userId,
          "lowerId": lowerId,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserLowerTeamCount',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取下级用户的团队数量(个人代理,推广员)
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  /// * [skip] 类型: [int], 必填, 跳过多少条
  /// * [limit] 类型: [int], 必填, 每页多少条
  ///
  /// * [startDT] 类型: [String], 选填, 开始时间20190801
  /// * [endDT] 类型: [String], 选填, 结束时间20190801
  /// * [merchantCityId] 类型: [String], 选填, 城市id
  /// * [tagCode] 类型: [String], 选填, 行业编码
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<List<GetUserMerchantListResponseData>?> getUserMerchantList({
    required String userId,
    required int skip,
    required int limit,
    String? startDT,
    String? endDT,
    String? merchantCityId,
    String? tagCode,
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<GetUserMerchantListResponseData>>(
        path: PromoteApi.getUserMerchantListUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "userId": userId,
          "skip": skip,
          "limit": limit,
          "startDT": startDT,
          "endDT": endDT,
          "merchantCityId": merchantCityId,
          "tagCode": tagCode,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserMerchantList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取下级用户的团队列表(个人代理、推广员)
  ///
  /// * 参数
  ///
  /// * [userId] 类型: [String], 必填, 用户id
  /// * [lowerId] 类型: [String], 必填, 下级id
  /// * [skip] 类型: [int], 必填, 跳过多少条
  /// * [limit] 类型: [int], 必填, 每页多少条
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  Future<List<GetUserLowerTeamListResponseData>?> getUserLowerTeamList({
    required String userId,
    required String lowerId,
    required int skip,
    required int limit,
    bool? loading,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<GetUserLowerTeamListResponseData>>(
        path: PromoteApi.getUserLowerTeamListUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "userId": userId,
          "lowerId": lowerId,
          "skip": skip,
          "limit": limit,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserLowerTeamList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 保存请求参数, 参数随便添加
  ///
  /// * [appId] 类型: [String], 选填, appId
  /// * [scene] 类型: [String], 选填, scene
  /// * [page] 类型: [String], 选填, page
  /// * [size] 类型: [String], 选填, size
  /// * [userId] 类型: [String], 选填, userId
  /// * [userCode] 类型: [String], 选填, userCode
  /// * [inviteCode] 类型: [String], 选填, inviteCode
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<String?> getParamsSave({
    String? appId,
    String? scene,
    String? page,
    String? size,
    String? userId,
    String? userCode,
    String? inviteCode,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().postResult<String>(
        path: PromoteApi.getParamsSaveUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "appId": appId,
          "scene": scene,
          "page": page,
          "size": size,
          "userId": userId,
          "userCode": userCode,
          "inviteCode": inviteCode,
        },
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getParamsSave',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 保存请求参数, 参数随便添加
  ///
  /// * [userId] 类型: [String], 必填, 接收用户ID
  /// * [scene] 类型: [String], 必填, 场景
  /// * [page] 类型: [String], 必填, 页面
  ///
  /// * [appId] 类型: [String], 选填, appId
  /// * [size] 类型: [String], 选填, 尺寸
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<String?> getWxmlQrcodeMap({
    required String userId,
    required String scene,
    required String page,
    String? appId,
    String? size,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().getResult<String>(
        path: PromoteApi.getWxmlQrcodeMapUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "userId": userId,
          "scene": scene,
          "page": page,
          "appId": appId,
          "size": size,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getWxmlQrcodeMap',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }
}
