import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_chat_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_list_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';

/// C端直播用户端播放页面绑定类
class LivePlayBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<LiveChatController>(() => LiveChatController());
    Get.lazyPut<LivePlayController>(() => LivePlayController());
    Get.lazyPut<ShareController>(() => ShareController());
  }
}

/// C/B端直播详情页面绑定类
class LiveDetailBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<LiveDetailController>(() => LiveDetailController());
    Get.lazyPut<LivePlayController>(() => LivePlayController());
  }
}

/// B端直播主播端视频直播页面绑定类
class LiveStartBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<LiveStartController>(() => LiveStartController());
    Get.lazyPut<LiveStartShortVideoListController>(
        () => LiveStartShortVideoListController());
    Get.lazyPut<LiveStartShortVideoController>(
        () => LiveStartShortVideoController());
    Get.lazyPut<LiveStartPushController>(() => LiveStartPushController());
  }
}

/// B端短视频页面绑定类
class ShortVoidBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<LiveStartShortVideoListController>(
        () => LiveStartShortVideoListController());
    Get.lazyPut<LiveStartShortVideoController>(
        () => LiveStartShortVideoController());
  }
}

/// B端直播主播端推流页面绑定类
class LivePushBinding implements Bindings {
  /// 绑定控制器
  @override
  void dependencies() {
    Get.lazyPut<LiveChatController>(() => LiveChatController());
    Get.lazyPut<LivePushController>(() => LivePushController());
  }
}
