import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_renew_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_service_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/resident_function_filter_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/upgrade_renew_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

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

  ///获取已经购买的增值服务
  final payServiceInfoList = <PayServiceInfoEntity>[].obs;

  ///功能列表
  final residentFunctionFilter = <String, ResidentFunctionFilterEntity>{}.obs;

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
      final merchantType = result[0].merchantType;
      chooseMerchantType(merchantType);
      getResidentInfo(merchantType);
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
