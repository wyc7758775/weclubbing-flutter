import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/message_center/controller/message_center_controller.dart';

/// 绑定类
class MessageCenterBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<MessageCenterController>(() => MessageCenterController());
  }
}
