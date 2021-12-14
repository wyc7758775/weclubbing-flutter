import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_daliy_poster_controller.dart';

/// 绑定类
class DeliyPosterBindings implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<BusinessDaliyPosterController>(() {
      return BusinessDaliyPosterController();
    });
  }
}
