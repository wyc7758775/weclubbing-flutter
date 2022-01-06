import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/member_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_details_service.dart';

///  预充值控制器
class RechargeController extends GetxController with MemberCardDetailsService {
  ///  构造
  RechargeController();

  ///  控制器
  final vipController = Get.find<MemberCardDetailsController>();

  ///  累计充值金额
  final _countMoney = 0.obs;

  ///  累计充值金额
  int get countMoney => _countMoney.value;
  set countMoney(int value) {
    _countMoney(value);
  }

  ///  可用金额
  final _balance = 0.obs;

  ///  可用金额
  int get balance => _balance.value;
  set balance(int value) {
    _balance(value);
  }

  ///  初始化
  @override
  void onInit() {
    super.onInit();
    refreshMoney();
  }

  ///  刷新金额
  void refreshMoney() async {
    final result = await getByMerchantCode(
        merchantCode: vipController.memberCardDetails.storeCode ?? "");
    countMoney = result["total"] as int;
    balance = result["balance"] as int;
  }
}
