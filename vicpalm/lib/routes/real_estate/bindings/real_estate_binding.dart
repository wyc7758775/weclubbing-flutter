import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/controllers/real_estate_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/template/controllers/controller.dart';

/// 绑定类
class RealEstateBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<RealEstateController>(() => RealEstateController());
  }
}
