import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepare_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:tx_lite_av_sdk/tx_lite_av_sdk.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
// json
import 'dart:convert';

import 'live_start_controller.dart';

/// 控制器
class LivePushController extends GetxController with LiveService {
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
    String licenceURL =
        'http://license.vod2.myqcloud.com/license/v1/68386ef2ae2b39a6ad14bcba4d0db39e/TXLiveSDK.licence';
    String licenceKey = '077b65c298b050aa6a239854deb689a9';
    TxLiteAvSdk.registerApp(licenceURL, licenceKey);
    pushListener.addListener(_listener);

    final _companyResult = await getCompanyGoodsTypeList(
        merchantCode: _userController.userInfo.merchantCode ?? '');
    print(_companyResult);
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

  /// 用户信息控制器
  final _userController = Get.find<UserController>();

  /// 是否已经开始推流
  final _isStartPush = false.obs;
  bool get isStartPushValue => _isStartPush.value;
  set isStartPushValue(bool value) {
    _isStartPush(value);
  }

  /// 正在推流，还是暂停
  final _isPush = false.obs;
  bool get isPushValue => _isPush.value;
  set isPushValue(bool value) {
    _isPush(value);
  }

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

  /// 开始推流
  void startPush(String pushUrl) {
    if (!isInitView) {
      return;
    }
    pushController.startPush(pushUrl);
  }

  /// 停止推流
  void stopPush() {
    if (!isInitView) {
      return;
    }
    pushController.stopPush();
  }

  /// 切换前后摄像头
  void switchCamera() {
    if (!isInitView) {
      return;
    }
    pushController.switchCamera();
  }

  /// 暂停推流
  void pausePush() {
    if (!isInitView) {
      return;
    }
    pushController.pausePush();
  }

  /// 恢复推流
  void resumePush() {
    if (!isInitView) {
      return;
    }
    pushController.resumePush();
  }

  /// 请求预播列表
  Future<DSListRequestNetworkResult<LivePushPrepareEntity>>
      getRequestRecordingPrecast(
    int _pageIndex,
  ) async {
    final result = await getRecordingPrecast(
      _pageIndex,
      20,
      _controller.chatroomData.id ?? '',
    );
    final _arr = <LivePushPrepareEntity>[];
    if (result != null && result['list'] != null) {
      for (final e in (result['list'] ?? <dynamic>[]) as List) {
        _arr.add(LivePushPrepareEntity().fromJson(e as Map<String, dynamic>));
      }
    }
    if (result != null) {
      return DSListRequestNetworkResult(
        noMore: _arr.isEmpty,
        data: _arr,
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }

  Future<DSListRequestNetworkResult<LivePushProductsList>>
      getRequestInrewardPage(
    int _pageIndex,
  ) async {
    final result = await getInrewardPage(
      pageIndex: _pageIndex,
      pageLimit: 20,
      storeCode: _userController.userInfo.merchantCode ?? '',
    );
    if (result != null) {
      return DSListRequestNetworkResult(
        noMore: result.xList == null || result.xList!.isEmpty,
        data: result.xList ?? [],
      );
    }

    return DSListRequestNetworkResult(
      noMore: true,
      data: [],
    );
  }
}
