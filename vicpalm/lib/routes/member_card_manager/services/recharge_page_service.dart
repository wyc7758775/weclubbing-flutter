import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/member_card_list_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/merchant_member_balance_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/recharge_page_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/record_list_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/repositories/subbranch_repository.dart';

/// 数据层服务
mixin RechargePageService {

  final _rechargePageRepository = RechargePageRepository();


  /// 会员卡列表
  Future<ApiClientResult<Map<String, dynamic>>> getRechargePageMerchantMemberBalanceService({
    String merchantCode = "",
  }) async {
    try {
      final _result = await _rechargePageRepository.rechargePageMerchantMemberBalanceRepository(
merchantCode: merchantCode
      );
      if (_result.isDataValid) {
        return _result;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<Map<String, dynamic>>();
  }

    /// 充值
    Future<ApiClientResult<dynamic>>rechargeOptService({
      String merchantCode="",
      String couponCode="",
      String amount="",
      String channel="channel_joinpay",
}) async {
    try {
    final _result = await _rechargePageRepository.merchantMemberBalanceRechargeRepository(
merchantCode: merchantCode,couponCode: couponCode,
      amount: amount,channel: channel
    );
    if (_result.isDataValid) {
    return _result;
    }
    } catch (error, stackTrace) {
    Logger().debug(
    '',
    error: error,
    stackTrace: stackTrace,
    );
    }
    return ApiClientResult<dynamic>();
    }


    /// 银行卡列表
    Future<ApiClientResult<dynamic>>getBankerCardListService() async {
    try {
    final _result = await _rechargePageRepository.bankerCardListRepository(

    );
    if (_result.isDataValid) {
    return _result;
    }
    } catch (error, stackTrace) {
    Logger().debug(
    '',
    error: error,
    stackTrace: stackTrace,
    );
    }
    return ApiClientResult<dynamic>();
    }


  }
