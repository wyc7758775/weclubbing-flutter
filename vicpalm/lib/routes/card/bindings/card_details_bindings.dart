import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class CardDetailsBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    // Get.lazyPut<CardSoundController>(() => CardSoundController());
    Get.lazyPut<CardDetailsController>(() {
      return CardDetailsController();
    });
    Get.lazyPut<OtherCardDetailsController>(() => OtherCardDetailsController());
    Get.lazyPut<ShoppingPanelController>(() => ShoppingPanelController());

    /// 选择模板控制器
    Get.put(ChooseCardTemplateController());
  }
}
