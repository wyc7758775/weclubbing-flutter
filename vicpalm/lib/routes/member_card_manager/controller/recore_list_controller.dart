
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/balance_record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/record_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/services/subbranch_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/foundation.dart';
/// 控制器
class RecordListController extends GetxController with RecordListService  {


  final recordList = <RecordListHistoryPageForClient>[].obs;
  final balanceRecordList = <BalanceRecordListList>[].obs;
  final recordListLength = 0.obs;


  /// 构造
  RecordListController();



  ///  记录列表
  Future<ApiClientResult<RecordListEntity>> getRecordListAction(
      {
        String userCode="",
        int index=1,
        int limit=20,
        String filter="",
        String storeCode="",
        String type="",
        String operation="",
        String historySource="",
        String startTime="",
        String endTime="",
        String requestType="",
      }) async {
    try {
      if (index=="1"||index==1){
        recordList.clear();
      }
      final result = await getRecordListService(userCode: userCode,index: index,limit: limit,filter: filter,storeCode: storeCode,type: type,operation: operation,historySource: historySource,startTime: startTime,endTime: endTime,requestType: requestType);
      print("记录列表"+result.toJson().toString());
      ApiClientResult<RecordListEntity> model = result;
      final RecordListEntity entity = model.data!;

      if (entity.historyPageForClient!.length > 0){
        recordList.addAll(entity.historyPageForClient as List<RecordListHistoryPageForClient>);
        print("clerkList$recordList");
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '记录列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<RecordListEntity>();
  }



  ///  记录列表
  Future<ApiClientResult<BalanceRecordListEntity>> getMerchantMemberBalanceAction(
      {
        String userCode="",
        int index=1,
        int limit=20,
        String merchantCode="",
        String types="",
        String startDate=""

      }) async {
    try {
      if (index=="1"||index==1){
        recordList.clear();
      }
      final result = await getMerchantMemberBalanceService(userCode: userCode,merchantCode: merchantCode,types: types,index: index,limit: limit);
      print("预充值列表"+result.toJson().toString());
      ApiClientResult<BalanceRecordListEntity> model = result;
      final BalanceRecordListEntity entity = model.data!;
      //
      if (entity.xList!.length > 0){
        balanceRecordList.addAll(entity.xList as List<BalanceRecordListList>);
        print("clerkList$balanceRecordList");
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '预充值列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<BalanceRecordListEntity>();
  }


}

