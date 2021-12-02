import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_renew_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_renew_upgrade_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_service_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/resident_function_filter_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/upgrade_renew_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';

/// 升级续费控制器
class UpgradeRenewController extends GetxController with UpgradeRenewService {
  ///
  UpgradeRenewController();

  ///
  final _userController = Get.find<UserController>();

  ///选择升级续费的企业类型
  final chooseMerchantType = "".obs;

  ///续费资费列表
  final feeRenewList = <FeePayRenewEntity>[].obs;

  ///续费资费列表
  final feeRenewListMap = <String, FeePayRenewDefaultSelect>{}.obs;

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

  ///
  final feePayServicesList = <FeePayServicesEntity>[].obs;

  ///
  final _renewUpgradePayInfo = PayRenewUpgradeInfoEntity().obs;

  /// get
  PayRenewUpgradeInfoEntity get renewUpgradePayInfo =>
      _renewUpgradePayInfo.value;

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
  }

  ///
  void getRenewFee() async {
    //续费服务
    final result = await getFeeRenewList();
    if (result.isNotEmpty) {
      feeRenewList(result);

      final mineMerchantType = _userController.merchantInfo.merchantType;

      final map = <String, FeePayRenewDefaultSelect>{};
      feePayServicesList.clear();
      for (int i = 0; i < result.length; i++) {
        final item = result[i];
        final type = item.merchantType ?? "";
        if (type != "") {
          if (type == mineMerchantType) {}
          final defaultSelect = item.defaultSelect;
          if (defaultSelect != null) {
            map[type] = defaultSelect;
            map[type]?.choose = true;
            final payfee = FeePayServicesEntity();
            payfee.code = defaultSelect.code;
            payfee.ticketCode = defaultSelect.ticketCode;
            feePayServicesList.add(payfee);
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
    final result = await getRenewUpgradeInfo(chooseMerchantType.value,
        promoterCode.value, ticketCode.value, feePayServicesList);
    _renewUpgradePayInfo(result);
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
    }
  }
}
