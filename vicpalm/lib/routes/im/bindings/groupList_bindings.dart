import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_groupslist_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class IMChatGrouosListBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<IMChatGrouosListController>(() {
      return IMChatGrouosListController();
    });
    // Get.lazyPut<IMChatGrouosListController>(() => IMChatGrouosListController());
  }
}
