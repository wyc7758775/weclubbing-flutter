import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/corporate_rank_controller.dart';

///绑定控制器
class CorporateBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CorporateController>(() => CorporateController());
  }
}
