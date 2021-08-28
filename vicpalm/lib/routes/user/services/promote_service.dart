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
import 'package:com_weclubbing_vicpalm/routes/user/repositories/promote_repository.dart';

/// 我的推广相关服务
mixin PromoteService {
  /// 推广接口实例
  final _promoteRepository = PromoteRepository();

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
}
