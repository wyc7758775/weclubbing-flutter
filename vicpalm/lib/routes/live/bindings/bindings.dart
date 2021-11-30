import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_video_list_controller.dart';

/// 绑定类
class LivePlayBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<LivePlayController>(() => LivePlayController());
  }
}

/// 绑定类
class LivePushBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<LivePushController>(() => LivePushController());
  }
}

/// 绑定类
class LiveStartBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<LiveStartController>(() => LiveStartController());
    Get.lazyPut<LiveStartVideoListController>(
        () => LiveStartVideoListController());
    Get.lazyPut<LiveStartVideoController>(() => LiveStartVideoController());
    Get.lazyPut<LiveStartPushController>(() => LiveStartPushController());
  }
}

/// 绑定类
class LiveDetailBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<LiveDetailController>(() => LiveDetailController());
    Get.lazyPut<LivePlayController>(() => LivePlayController());
  }
}
