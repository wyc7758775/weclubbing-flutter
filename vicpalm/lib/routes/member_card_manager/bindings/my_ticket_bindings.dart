import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/my_ticket_controller.dart';

/// 绑定类
class MyTicketBindings implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<MyTicketController>(() {
      return MyTicketController();
    });
  }
}
