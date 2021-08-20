import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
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
}
