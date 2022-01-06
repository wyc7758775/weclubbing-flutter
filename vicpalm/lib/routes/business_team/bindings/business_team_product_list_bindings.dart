import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_product_list_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class BusinessTeamProductListBindings implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<BusinessTeamProductListController>(() {
      return BusinessTeamProductListController();
    });
  }
}
