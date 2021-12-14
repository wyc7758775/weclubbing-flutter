import 'package:com_weclubbing_vicpalm/routes/user/controllers/invite_intelligent_card_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

/// 邀请智能名片Binding
class InviteIntelligentCardBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<InviteIntelligentCardController>(
        () => InviteIntelligentCardController());
  }
}
