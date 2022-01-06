import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/choose_coupon_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/recharge_controller.dart';

/// 绑定类
class ChooseCouponBindings implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<ChooseCouponController>(() {
      return ChooseCouponController();
    });
    Get.lazyPut<RechargeController>(() {
      return RechargeController();
    });
  }
}
