import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/edit_temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/temporary_card_details_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class EditTemporaryCardBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<EditTemporaryCardController>(() {
      return EditTemporaryCardController();
    });
    Get.lazyPut<TemporaryCardDetailsController>(() {
      return TemporaryCardDetailsController();
    });
    Get.lazyPut<TemporaryCardController>(() {
      return TemporaryCardController();
    });
  }
}
