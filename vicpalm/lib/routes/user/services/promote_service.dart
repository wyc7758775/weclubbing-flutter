import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/cert_save_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_count_credit_code_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_cert_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_count_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_page_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_merchant_bank_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_qualification_and_identity_certification_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_settlement_sum_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_manage_all_data_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_promoter_relation_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/promote_repository.dart';

/// 我的推广相关服务
mixin PromoteService {
  /// 推广接口实例
  final _promoteRepository = PromoteRepository();

  /// ----------
  /// 收益提现
  /// ----------

  /// 获取用户金额
  Future<GetSettlementSumResponseData?> getSettlementSum({
    String model = "",
  }) async {
    try {
      final _result = await _promoteRepository.getSettlementSum(
        model: model,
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
  Future<GetQualificationAndIdentityCertificationResponseEntity?>
      getQualificationAndIdentityCertification() async {
    final GetQualificationAndIdentityCertificationResponseEntity
        _getQualificationAndIdentityCertificationResponseEntity =
        GetQualificationAndIdentityCertificationResponseEntity();
    try {
      await Future.wait([
        _promoteRepository.getPersonalCert(type: "idCard"),
        _promoteRepository.getPersonalCert(type: "license"),
      ]).then((value) {
        final idCard = value[0];
        final license = value[1];

        if (idCard.isDataValid) {
          _getQualificationAndIdentityCertificationResponseEntity
              .idCardCertification = idCard.data;
        }
        if (license.isDataValid) {
          _getQualificationAndIdentityCertificationResponseEntity
              .licenseCertification = license.data;
        }
      });

      return _getQualificationAndIdentityCertificationResponseEntity;
    } catch (error, stackTrace) {
      Logger().debug(
        'getQualificationAndIdentityCertification',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取对公银行卡
  Future<GetMerchantBankCardResponseData?> getMerchantBankCard() async {
    try {
      final _result = await _promoteRepository.getMerchantBankCard();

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
  Future<List<GetIncomePageResponseData>?> getIncomePage({
    int limit = 10,
    int index = 1,
    String startTime = "",
    String endTime = "",
    String status = "1",
    String timeType = "timeST",
  }) async {
    try {
      final _result = await _promoteRepository.getIncomePage(
        limit: limit,
        index: index,
        startTime: startTime,
        endTime: endTime,
        status: status,
        timeType: timeType,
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
  Future<GetIncomeCountResponseData?> getIncomeCount({
    String startTime = "",
    String endTime = "",
    String status = "",
  }) async {
    try {
      final _result = await _promoteRepository.getIncomeCount(
        status: status,
        startTime: startTime,
        endTime: endTime,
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
  Future<List<GetCertListResponseData>?> getCertList() async {
    try {
      final _result = await _promoteRepository.getCertList();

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
  Future<GetCountCreditCodeResponseData?> getCountCreditCode({
    required String creditCode,
  }) async {
    try {
      final _result =
          await _promoteRepository.getCountCreditCode(creditCode: creditCode);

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
  Future<ApiClientResult<CertSaveResponseEntity>?> certSave({
    required String items,
    required String licenseAndBank,
  }) async {
    try {
      final _result = await _promoteRepository.certSave(
        items: items,
        licenseAndBank: licenseAndBank,
      );

      return _result;
    } catch (error, stackTrace) {
      Logger().debug(
        'certSave',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// ----------
  /// 推广管理
  /// ----------

  ///  获取推广管理总数据
  Future<GetManageAllDataResponseEntity?> getManageAllData({
    required String userId,
  }) async {
    final GetManageAllDataResponseEntity _allData =
        GetManageAllDataResponseEntity();
    try {
      await Future.wait([
        _promoteRepository.getAgentPartnerStatus(),
        _promoteRepository.getPromoterRelationCityList(userId: userId),
        _promoteRepository.getPromoterRelationUserInfo(userId: userId),
        _promoteRepository.getPromoterRelationTagList(userId: userId),
        _promoteRepository.getPromoterRelationMerchantCount(userId: userId),
      ]).then((value) {
        final _status =
            value[0] as ApiClientResult<GetAgentPartnerStatusResponseData>;
        final _cityList = value[1]
            as ApiClientResult<List<GetPromoterRelationCityListResponseData>>;
        final _userInfo = value[2]
            as ApiClientResult<GetPromoterRelationUserInfoResponseData>;
        final _tagList = value[3]
            as ApiClientResult<List<GetPromoterRelationTagListResponseData>>;
        final _merchantCount = value[4];

        if (_status.isDataValid) {
          _allData.agentPartnerStatus = _status.data;
        }
        if (_cityList.isDataValid) {
          _allData.promoterRelationCityList = _cityList.data;
        }
        if (_userInfo.isDataValid) {
          _allData.promoterRelationUserInfo = _userInfo.data;
        }
        if (_tagList.isDataValid) {
          _allData.promoterRelationTagList = _tagList.data;
        }
        if (_merchantCount.isDataValid) {
          _allData.promoterRelationMerchantCount =
              (_merchantCount.data ?? 0) as int;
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

    return null;
  }

  /// 获取用户推广企业列表 测试: userId:99
  Future<List<GetPromoterRelationMerchantListResponseData>?>
      getPromoterRelationMerchantList({
    required String userId,
    required int skip,
    required int limit,
    String? startDT,
    String? endDT,
    String? merchantCityId,
    String? tagCode,
  }) async {
    try {
      final _result = await _promoteRepository.getPromoterRelationMerchantList(
        userId: userId,
        skip: skip,
        limit: limit,
        startDT: startDT,
        endDT: endDT,
        merchantCityId: merchantCityId,
        tagCode: tagCode,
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
}
