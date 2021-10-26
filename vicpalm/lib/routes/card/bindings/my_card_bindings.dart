import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/address_book_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class MyCardBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<MyCardController>(() {
      return MyCardController();
    });
    Get.lazyPut<AddressBookController>(() {
      return AddressBookController();
    });
  }
}
