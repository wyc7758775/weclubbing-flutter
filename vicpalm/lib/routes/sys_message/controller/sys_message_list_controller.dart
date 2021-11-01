
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/services/subbranch_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/services/sys_message_service.dart';
import 'package:flutter/foundation.dart';
/// 控制器
class SysMessageListController extends GetxController with SysMessageService  {


  // final subbranchList = <SubbranchListList>[].obs;
  // final searchSubbranchList = <SubbranchListList>[].obs;

  /// 构造
  SysMessageListController();

  //
  //
  // /// 获取商家客户列表
  // Future<ApiClientResult<SubbranchListEntity>> getSubbranchListAction(
  //     {String merchantCode="",
  //       String index="",
  //       String limit="",
  //       String orderBy="",
  //       String orderValue="",
  //       int startTime=0,
  //       int endTime=9999999999999
  //     }) async {
  //   try {
  //     if (index=="1"||index==1){
  //       subbranchList.clear();
  //     }
  //     final result = await getSubbranchListService(merchantCode:merchantCode, index: index,limit: limit,orderBy: orderBy,orderValue: orderValue,startTime: startTime,endTime: endTime);
  //     print("分店管理列表"+result.toJson().toString());
  //     ApiClientResult<SubbranchListEntity> model = result;
  //     final SubbranchListEntity entity = model.data!;
  //
  //     if (entity.xList!.length > 0){
  //       subbranchList.addAll(entity.xList!);
  //       print("clerkList"+subbranchList.toString());
  //     }
  //
  //     return result;
  //   } catch (error, stackTrace) {
  //     Logger().debug(
  //       '分店管理列表',
  //       error: error,
  //       stackTrace: stackTrace,
  //     );
  //   }
  //
  //   return ApiClientResult<SubbranchListEntity>();
  // }



}
