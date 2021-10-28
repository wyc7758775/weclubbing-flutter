
import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/bank_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/recharge_page_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/record_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/services/subbranch_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/foundation.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
/// 控制器
class RechargePageController extends GetxController with RechargePageService  {

  //
  final bankEntityList = <BankEntity>[].obs;
  final total = 0.obs;
  final balance = 0.obs;


  /// 构造
  RechargePageController();



  ///  余额
  Future<ApiClientResult<Map<String, dynamic>>> getRechargePageMerchantMemberBalanceAction(
      {
        String merchantCode = "",
      }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), ()  {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      // if (index=="1"||index==1){
        bankEntityList.clear();
      // }
      final result = await getRechargePageMerchantMemberBalanceService(merchantCode:merchantCode );
       _toastCancel();
      print("余额"+result.toJson().toString());
      // ApiClientResult<BankEntity> model = result;
      // final BankEntity entity = model.data!;
      //
      // if (entity.historyPageForClient!.length > 0){
      //   recordList.addAll(entity.historyPageForClient as List<RecordListHistoryPageForClient>);
      //   print("clerkList$recordList");
      // }
      ApiClientResult<Map<String, dynamic>> entity = result;
      Map<String, dynamic> dic = entity.data as Map<String, dynamic>;
      total(dic["total"] as int);
      balance(dic["balance"] as int);

      return result;
    } catch (error, stackTrace) {
       _toastCancel();
      Logger().debug(
        '余额',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<Map<String, dynamic>>();
  }

  ///  充值
  Future<ApiClientResult<dynamic>> rechargeOptAction(
      {
        String merchantCode="",
        String couponCode="",
        String amount="",
        String channel="channel_joinpay",
      }) async {


    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), ()  {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      // if (index=="1"||index==1){
      //   recordList.clear();
      // }
      final result = await rechargeOptService(merchantCode:merchantCode,couponCode: couponCode,amount: amount,channel: channel);
       _toastCancel();
      print("充值"+result.toJson().toString());
      // ApiClientResult<RecordListEntity> model = result;
      // final RecordListEntity entity = model.data!;
      //
      // if (entity.historyPageForClient!.length > 0){
      //   recordList.addAll(entity.historyPageForClient as List<RecordListHistoryPageForClient>);
      //   print("clerkList$recordList");
      // }

      return result;
    } catch (error, stackTrace) {
       _toastCancel();
      Logger().debug(
        '充值',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<dynamic>();
  }


  // ///  银行卡列表
  // Future<ApiClientResult<List<BankEntity>>> getBankerCardListAction() async {
  //   try {
  //     // if (index=="1"||index==1){
  //     //   recordList.clear();
  //     // }
  //     final result = await getBankerCardListService();
  //     print("银行卡列表"+result.toJson().toString());
  //     // ApiClientResult<RecordListEntity> model = result;
  //     // final RecordListEntity entity = model.data!;
  //     //
  //     // if (entity.historyPageForClient!.length > 0){
  //     //   recordList.addAll(entity.historyPageForClient as List<RecordListHistoryPageForClient>);
  //     //   print("clerkList$recordList");
  //     // }
  //
  //     return result;
  //   } catch (error, stackTrace) {
  //     Logger().debug(
  //       '银行卡列表',
  //       error: error,
  //       stackTrace: stackTrace,
  //     );
  //   }
  //
  //   return ApiClientResult<List<BankEntity>>();
  // }

  ///  银行卡列表
  Future<List<BankEntity>> getBankerCardListAction() async {
    try {
      // if (index=="1"||index==1){
      //   recordList.clear();
      // }
      final result = await getBankerCardListService();
      // print("银行卡列表"+result.toJson().toString());
      // ApiClientResult<RecordListEntity> model = result;
      // final RecordListEntity entity = model.data!;
      //
      // if (entity.historyPageForClient!.length > 0){
      //   recordList.addAll(entity.historyPageForClient as List<RecordListHistoryPageForClient>);
      //   print("clerkList$recordList");
      // }
      bankEntityList(result);
      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '银行卡列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return <BankEntity>[];
  }


}

