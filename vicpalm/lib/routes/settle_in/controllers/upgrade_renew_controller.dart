import 'dart:convert';
import 'dart:core';
import 'dart:core';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/renew_request.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_renew_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_renew_upgrade_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_service_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/resident_function_filter_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/upgrade_renew_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 升级续费控制器
class UpgradeRenewController extends GetxController with UpgradeRenewService {
  ///
  UpgradeRenewController();

  ///
  final _payController = Get.put(PayController());

  ///
  final _userController = Get.find<UserController>();

  ///选择升级续费的企业类型
  final chooseMerchantType = "".obs;

  ///续费资费列表
  final feeRenewList = <FeePayRenewEntity>[].obs;

  ///增值服务
  final feeRenewListMap = <String, List<FeePayRenewDefaultSelect>>{}.obs;

  ///获取已经购买的增值服务
  final payServiceInfoList = <PayServiceInfoEntity>[].obs;

  ///选择升级续费的企业类型
  final choosePayMerchantIndex = 0.obs;

  ///功能列表
  final residentFunctionFilter = <String, ResidentFunctionFilterEntity>{}.obs;

  ///
  final promoterCode = "".obs;

  ///
  final promoterController = TextEditingController();

  ///
  final ticketCode = "".obs;

  ///增值服务
  final feePayServicesList = <String, List<FeePayServicesEntity>>{}.obs;

  /// get

  ///
  final renewUpgradePayInfo = <String, FeePayInfoEntity>{}.obs;

  ///
  final selectPayType = "stepOnlineOnce".obs;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    init();
  }

  ///初始化
  void init() {
    getRenewFee();
    getPayService();
    getPromoterCode();
  }

  ///提交支付
  void submit() {
    if (_userController.merchantInfo.code == null) {
      DSToast.show(text: '企业信息为空');
      return;
    }
    if (feeRenewList.isEmpty) {
      DSToast.show(text: '资费信息为空，请退出后重新打开刷新页面');
      return;
    }

    final merchantType = chooseMerchantType.value;
    final service =
        feePayServicesList[merchantType] ?? <FeePayServicesEntity>[];
    final feeInfo = renewUpgradePayInfo[merchantType] ?? FeePayInfoEntity();
    String promoter = promoterCode.value;
    if (promoter == "") {
      promoter = promoterController.text;
    }
    final params = RenewRequest(
      services: const JsonEncoder().convert(service),
      ticketCode: ticketCode.value,
      promoterCode: promoter,
      type: feeInfo.type,
      merchantType: merchantType,
      stepType: selectPayType.value,
    );

    _payController.paySubmit(
        model: params, type: BuyType.renew, callBack: (value) {});
  }

  ///
  void getRenewFee() async {
    //续费服务
    final result = await getFeeRenewList();
    if (result.isNotEmpty) {
      feeRenewList(result);

      final mineMerchantType = _userController.merchantInfo.merchantType;

      final map = <String, List<FeePayRenewDefaultSelect>>{};

      for (int i = 0; i < result.length; i++) {
        final item = result[i];
        final type = item.merchantType ?? "";
        if (type != "") {
          final mapService =
              feePayServicesList[type] ?? <FeePayServicesEntity>[];
          mapService.clear();
          if (type == mineMerchantType) {}
          final defaultSelect = item.defaultSelect;
          if (defaultSelect != null) {
            final entity = defaultSelect;
            entity.choose = true;
            final entityArray = <FeePayRenewDefaultSelect>[];
            entityArray.add(entity);
            map[type] = entityArray;
            final payfee = FeePayServicesEntity();
            payfee.code = defaultSelect.code;
            payfee.ticketCode = defaultSelect.ticketCode;
            mapService.add(payfee);
          }
          if (type != "") {
            feePayServicesList[type] = mapService;
          }
        }
      }

      feeRenewListMap(map);
      final merchantType = result[0].merchantType;
      chooseMerchantType(merchantType);
      getResidentInfo(merchantType);

      ///获取资费
      getRenewUpgradePayInfo();
    }
  }

  ///
  void getPayService() async {
    //付费增值服务
    final merchantCode = _userController.userInfo.merchantCode ?? "";
    final payService = await getPayServiceInfoList(merchantCode);

    if (payService.isNotEmpty) {
      payServiceInfoList(payService);
    }

    ///入驻入驻的情况添加进去
    if (merchantCode != "") {
      final merchantCheckIn = PayServiceInfoEntity();
      merchantCheckIn.timeST = _userController.merchantInfo.checkInST;
      merchantCheckIn.timeET = _userController.merchantInfo.checkInET;
      merchantCheckIn.timeCheck = 1;
      merchantCheckIn.serviceName = "入驻情况";
      payServiceInfoList.insert(0, merchantCheckIn);
    }
  }

  ///获取资费
  void getRenewUpgradePayInfo() async {
    final result = await getRenewUpgradeInfo(
        chooseMerchantType.value,
        promoterCode.value,
        ticketCode.value,
        feePayServicesList[chooseMerchantType.value] ?? []);
    if (chooseMerchantType.value != "") {
      renewUpgradePayInfo[chooseMerchantType.value] = result;
    }

    ///_renewUpgradePayInfo(result);
  }

  ///获取企业类型信息
  void getResidentInfo(String? merchantType) async {
    //付费增值服务
    if (merchantType != null && merchantType != "") {
      chooseMerchantType.value = merchantType;
      final payService = await getResidentFilterInfo(merchantType);
      if (payService.xList != null && payService.xList!.isNotEmpty) {
        residentFunctionFilter[merchantType] = payService;
      }
      getRenewUpgradePayInfo();
    }
  }

  ///获取推广员code
  void getPromoterCode() async {
    final userId = _userController.merchantInfo.promoterId;
    final _result =
        await _userController.getUserInfoByIdService(userId: userId!);
    if (_result != null &&
        _result.data != null &&
        _result.data!.promoterCode != null) {
      promoterCode(_result.data!.promoterCode);
    }
  }
}
