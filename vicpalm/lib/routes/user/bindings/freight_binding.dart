import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/freight_controller.dart';

///绑定控制器
class FreightBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FreightController>(() => FreightController());
  }
}
