
import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/services/subbranch_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/foundation.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
/// 控制器
class MemberCardDetailsController extends GetxController with MemberCardDetailsService  {


  final memberCardDetailsEntity = MemberCardDetailsEntity().obs;



  /// 构造
  MemberCardDetailsController();



  /// 获取商家客户列表
  Future<ApiClientResult<MemberCardDetailsEntity>> getMemberCardDetailsAction(
      {
        String userCode="",
        String vipStoreCode="",
      }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), ()  {
      print("2秒后执行");
      _toastCancel();
    });
    try {

      final result = await getMemberCardListService(userCode: userCode,vipStoreCode:vipStoreCode);
      _toastCancel();
      print("会员卡详情"+result.toJson().toString());
      ApiClientResult<MemberCardDetailsEntity> model = result;
      final MemberCardDetailsEntity entity = model.data!;
      this.memberCardDetailsEntity(entity);
      // if (entity.xList!.length > 0){
      //   memberCardList.addAll(entity.xList!);
      //   print("clerkList"+memberCardList.toString());
      // }

      return result;
    } catch (error, stackTrace) {
      _toastCancel();
      Logger().debug(
        '会员卡详情',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<MemberCardDetailsEntity>();
  }


}

