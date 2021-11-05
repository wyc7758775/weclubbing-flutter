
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
import 'package:com_weclubbing_vicpalm/routes/sys_message/services/sys_message_service.dart';
import 'package:flutter/foundation.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
/// 控制器
class SysMessageListController extends GetxController with SysMessageService  {


  final sysMsgArray = <SysMsgList>[].obs;
  // final searchSubbranchList = <SubbranchListList>[].obs;

  /// 构造
  SysMessageListController();


  ///
  Future<ApiClientResult<dynamic>> msgListAction(
      {
        required String index,
        required String limit,
        required String permission,//系统/权限(0/1)
        String types="",//消息类型列表json[msg.type.xx]
        String roles="",//身份权限json[roleSaleClerk, roleSaleManager, roleMerchant, roleChannel]
        int startDT=0,//开始时间
        int endDT=0,//结束时间
        String mainStoreCode="",//总店商家编码，传入该值后只能获取该总分店下的浏览记录，如果不是总店商家编码，则只会获取某个商家里的活动浏览记录
      }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 1), ()  {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      if (index=="1"||index==1){
        sysMsgArray.clear();
      }
      final result = await msgListService(index: index, limit: limit, permission: permission,types: types,roles: roles,startDT: startDT,endDT: endDT,mainStoreCode: mainStoreCode);
      print(""+result.toJson().toString());
      ApiClientResult<SysMsgEntity> model = result as ApiClientResult<SysMsgEntity>;
      final SysMsgEntity entity = model.data!;
      //
      if (entity.xList!.length > 0){
        sysMsgArray.addAll(entity.xList!);
        print("clerkList"+sysMsgArray.toString());
      }
      DSToast.show(text:  result.message as String);
      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<SubbranchListEntity>();
  }



  ///消息通知类型权限设置
  Future<dynamic> deleteMsgAction(
      {
        String ids="",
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
      final result = await deleteMsgService(ids: ids);
      // print("///消息通知类型权限设置"+result.toJson().toString());
      // ApiClientResult<SubbranchListEntity> model = result;
      // final SubbranchListEntity entity = model.data!;
      //
      // if (entity.xList!.length > 0){
      //   subbranchList.addAll(entity.xList!);
      //   print("clerkList"+subbranchList.toString());
      // }
      var dic = result as Map<String,dynamic>;
      DSToast.show(text:  dic["message"] as String);
      if (result["result"]==true){
        block(true);
      }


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
