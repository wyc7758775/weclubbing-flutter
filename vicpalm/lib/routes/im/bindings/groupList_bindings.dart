import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_groupslist_controller.dart';

import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';

/// 聊天详情绑定类
class IMChatGrouosListBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<IMChatGrouosListController>(() => IMChatGrouosListController());
  }
}
