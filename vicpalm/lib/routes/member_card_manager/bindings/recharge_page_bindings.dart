import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/controller/customer_data_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/member_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/member_card_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/recharge_page_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/recore_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/controller/subbranch_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class RechargePageBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<RechargePageController>(() {
      return RechargePageController();
    });
  }
}