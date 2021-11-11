
import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/services/subbranch_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/foundation.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
/// 控制器
class MemberCardListController extends GetxController with MemberCardListService  {


  final memberCardList = <MemberCardListList>[].obs;



  /// 构造
  MemberCardListController();



  /// 获取商家客户列表
  Future<ApiClientResult<MemberCardListEntity>> getMemberCardListAction(
      {
        String userCode="",
        int index=1,
        int limit=20,
        String filter="",
      }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    //延时500毫秒执行
    // Future.delayed(const Duration(milliseconds: 500), () async {
    //
    //   //延时执行的代码
    //   await _toastCancel();
    // });

    Timer(Duration(seconds: 2), ()  {
      print("2秒后执行");
       _toastCancel();
    });

    try {
      if (index=="1"||index==1){
        memberCardList.clear();
      }
      final result = await getMemberCardListService(userCode: userCode,index: index,limit: limit,filter: filter);
      // await _toastCancel();
      _toastCancel();
      print("会员卡列表"+result.toJson().toString());
      ApiClientResult<MemberCardListEntity> model = result;
      final MemberCardListEntity entity = model.data!;
      if (index=="1"||index==1){
        memberCardList.clear();
      }
      if (entity.xList!.length > 0){
        memberCardList.addAll(entity.xList!);
        print("clerkList"+memberCardList.toString());
      }else{
        DSToast.show(text:  index==1?"暂无数据":"没有更多数据了");
      }

      for(int i = 0;i<memberCardList.length;i++){
        print("+++"+memberCardList[i].storeCode.toString());
      }

      return result;
    } catch (error, stackTrace) {
      _toastCancel();
      Logger().debug(
        '会员卡列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<MemberCardListEntity>();
  }


}

