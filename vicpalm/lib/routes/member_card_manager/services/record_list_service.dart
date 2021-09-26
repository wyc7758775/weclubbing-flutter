import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/balance_record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/member_card_list_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/merchant_member_balance_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/repositories/record_list_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/repositories/subbranch_repository.dart';

/// 数据层服务
mixin RecordListService {
  final _recordListRepository = RecordListRepository();
  final _merchantMemberBalanceRepository = MerchantMemberBalanceRepository();


  /// 会员卡列表
  Future<ApiClientResult<RecordListEntity>>getRecordListService({
    String userCode="",
    int index=1,
    int limit=20,
    String filter="",
    String storeCode="",
    String type="",
    String operation="",
    String historySource="goods_pay",
    String startTime="",
    String endTime="",
    String requestType="",

  }) async {
    try {
      final _result = await _recordListRepository.recordListRepository(
          userCode:userCode,
          // historySource:historySource,
          requestType:requestType,
          // filter: filter,
          startTime:startTime,
          endTime:endTime,
          storeCode: storeCode,
          type:type,
          operation:operation,
          index:index,
          limit:limit,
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
    return ApiClientResult<RecordListEntity>();
  }




  /// 会员卡列表
  Future<ApiClientResult<BalanceRecordListEntity>>getMerchantMemberBalanceService({
    String userCode="",
    int index=1,
    int limit=20,
    String merchantCode="",
    String types="",
    String startDate=""


  }) async {
    try {
      final _result = await _merchantMemberBalanceRepository.merchantMemberBalanceRepository(
        userCode:userCode,
        merchantCode:merchantCode,
        types:types,
        startDate:startDate,
        index:index,
        limit:limit,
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
    return ApiClientResult<BalanceRecordListEntity>();
  }

}
