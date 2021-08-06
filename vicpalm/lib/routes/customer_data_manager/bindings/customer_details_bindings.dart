import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/controller/customer_data_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/controller/customer_details_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class CustomerDetailsPageBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<CustomerDetailsController>(() {
      return CustomerDetailsController();
    });
  }
}