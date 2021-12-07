import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_color_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/placard_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/video_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class AllDetailsBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    // Get.lazyPut<PlacardController>(() => PlacardController());
    // Get.lazyPut<VideoController>(() => VideoController());
    Get.lazyPut<OtherCardDetailsController>(() => OtherCardDetailsController());
    Get.lazyPut<ShoppingPanelController>(() => ShoppingPanelController());
    Get.lazyPut<BusinessCardController>(() => BusinessCardController());
    Get.lazyPut<BusinessCardColorsController>(
        () => BusinessCardColorsController());
    Get.lazyPut<BusinessSignController>(() => BusinessSignController());
  }
}
