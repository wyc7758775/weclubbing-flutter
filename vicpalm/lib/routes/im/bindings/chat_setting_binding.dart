import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_member_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_setting_controller.dart';

/// 绑定类
/// https://github.com/jonataslaw/getx/blob/master/documentation/zh_CN/dependency_management.md
class IMChatSettingBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<IMChatSettingController>(() {
      return IMChatSettingController();
    });
    Get.lazyPut<IMChatMemberController>(() => IMChatMemberController());
  }
}
