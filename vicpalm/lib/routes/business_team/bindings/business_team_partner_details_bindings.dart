import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_partner_details_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class BusinessTeamPartnerDetailsBindings implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<BusinessTeamPartnerDetailsController>(() {
      return BusinessTeamPartnerDetailsController();
    });
  }
}
