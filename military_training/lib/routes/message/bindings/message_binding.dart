import 'package:military_training/commons/get_x/get_x.dart';
import 'package:military_training/routes/message/controllers/message_controller.dart';

/// 绑定
class MessageBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.put(MessageController(), permanent: true);
  }
}
