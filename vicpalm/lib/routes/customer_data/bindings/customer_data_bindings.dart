import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/controller/customer_data_controller.dart';

/// 客户数据绑定类
class CustomerDataBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<CustomerDataController>(() {
      return CustomerDataController();
    });
  }
}
