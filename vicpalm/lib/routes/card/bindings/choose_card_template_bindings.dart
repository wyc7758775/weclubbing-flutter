import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/choose_card_template_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class ChooseCardTemplateBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<ChooseCardTemplateController>(
        () => ChooseCardTemplateController());
    Get.lazyPut<EditCardController>(() => EditCardController());
    Get.lazyPut<BusinessPartController>(() => BusinessPartController());
  }
}
