import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_groupslist_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class IMBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<IMController>(() {
      return IMController();
    });
    // Get.lazyPut<IMChatGrouosListController>(() => IMChatGrouosListController());
  }
}

/// 聊天详情绑定类
class IMChatDetailBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<IMChatDetailController>(() => IMChatDetailController());
  }
}