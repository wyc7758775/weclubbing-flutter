import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/controller/agent_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_manager_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_order_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_partner_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_partner_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/controllers/business_team_product_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/controller/customer_data_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class BusinessTeamPartnerListBindings implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<BusinessTeamPartnerListController>(() {
      return BusinessTeamPartnerListController();
    });
  }
}