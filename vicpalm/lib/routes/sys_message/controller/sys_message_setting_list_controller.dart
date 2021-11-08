
import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/group_name_change.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/services/subbranch_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/models/sys_msg_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/models/sys_msg_noti_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/services/sys_message_service.dart';
import 'package:flutter/foundation.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
/// 控制器
class SysMessageSettingListController extends GetxController with SysMessageService  {


  final sysMsgNotiEntityArray = <SysMsgNotiEntity>[].obs;
  // final searchSubbranchList = <SubbranchListList>[].obs;

  /// 构造
  SysMessageSettingListController();



  ///消息通知类型权限列表
Future<ApiClientResult<dynamic>> msgNotiListAction(
    ) async {
  // final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
  // Timer(Duration(seconds: 1), ()  {
  //   print("2秒后执行");
  //   _toastCancel();
  // });
  try {
    // if (index=="1"||index==1){
    // sysMsgNotiEntityArray.clear();
    // }
    final result = await msgNotiListService();
    print("///消息通知类型权限列表"+result.toJson().toString());
    ApiClientResult<List<SysMsgNotiEntity>> model = result as ApiClientResult<List<SysMsgNotiEntity>>;
    final List<SysMsgNotiEntity> entityList = model.data!;

    // if (entity.xList!.length > 0){
    sysMsgNotiEntityArray.clear();
    sysMsgNotiEntityArray.addAll(entityList);
      print("clerkList"+sysMsgNotiEntityArray.toString());
    // }

    return result;
  } catch (error, stackTrace) {
    Logger().debug(
      '  ///消息通知类型权限列表',
      error: error,
      stackTrace: stackTrace,
    );
  }

  return ApiClientResult<SubbranchListEntity>();
}
///消息通知类型权限设置
Future<ApiClientResult<dynamic>> msgNotiSettingAction(
  {
    required String type,
    required String status,
    required PublicCallback block,
}
    ) async {
  final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
  Timer(Duration(seconds: 1), ()  {
    print("2秒后执行");
    _toastCancel();
  });
  try {
    // if (index=="1"||index==1){
    //   subbranchList.clear();
    // }
    final result = await msgNotiSettingService(type: type,status: status);
    print("///消息通知类型权限设置"+result.toJson().toString());
    // ApiClientResult<SubbranchListEntity> model = result;
    // final SubbranchListEntity entity = model.data!;
    //
    // if (entity.xList!.length > 0){
    //   subbranchList.addAll(entity.xList!);
    //   print("clerkList"+subbranchList.toString());
    // }
    block(result.result);

    return result;
  } catch (error, stackTrace) {
    Logger().debug(
      ' ///消息通知类型权限设置',
      error: error,
      stackTrace: stackTrace,
    );
  }

  return ApiClientResult<SubbranchListEntity>();
}



}
