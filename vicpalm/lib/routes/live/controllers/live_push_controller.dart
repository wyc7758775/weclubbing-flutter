import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:tx_lite_av_sdk/tx_lite_av_sdk.dart';

import 'live_start_controller.dart';

/// 控制器
class LivePushController extends GetxController {
  /// 初始化
  LivePushController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    pushListener.addListener(_listener);

    /// 直播间推流链接
    print(_controller.pushUrl);
  }

  /// 视图 id
  int? viewId;

  /// 视图是否初始化
  bool get isInitView => viewId != null;

  /// 推送控制器
  final pushController = TxLiteAvSdkLivePusherController();

  /// 推送控制器
  final pushListener = TxLiteAvSdkListener();

  final _controller = Get.find<LiveStartController>();

  void _listener(TxLiteAvSdkListenerType type, dynamic params) {
    if (!isInitView) {
      return;
    }
    debugPrint('LivePushController: type($type) params($params)');
    // 直播网络状态通知
    if (type == TxLiteAvSdkListenerType.onNetStatus) {}
    // 推流事件通知
    if (type == TxLiteAvSdkListenerType.onPushEvent) {}
  }

  /// 视图创建回调
  void handleViewCreated(int id) {
    viewId = id;
    startPreview();
  }

  /// 开始预览
  void startPreview() {
    if (!isInitView) {
      return;
    }
    SchedulerBinding.instance!.addPostFrameCallback((timeStamp) {
      Future<void>.delayed(const Duration(milliseconds: 300)).then((_) {
        pushController.startPreview();
      });
    });
  }

  /// 停止预览
  void stopPreview() {
    if (!isInitView) {
      return;
    }
    pushController.stopPreview();
  }
}
