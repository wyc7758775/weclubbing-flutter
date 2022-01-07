import 'dart:async';
import 'dart:typed_data';
import 'package:flutter_sound_lite/flutter_sound.dart';
import 'package:logger/logger.dart' as logger;

import 'package:com_weclubbing_vicpalm/commons/device_orientation/device_orientation.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/commons/router/observer.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_chat_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_account_manage_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepares_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_video_manage_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/live_push_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/types.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:tx_lite_av_sdk/tx_lite_av_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'live_start_push_controller.dart';

/// 美颜等级类型
enum LivePushBeautyLevelType {
  /// 美颜磨皮效果
  beautyLevel,

  /// 美颜美白效果
  whiteningLevel,

  /// 美颜红润效果
  ruddyLevel,
}

/// 控制器
class LivePushController extends GetxController
    with LivePushService, WidgetsBindingObserver, RouteAware {
  /// 初始化
  LivePushController();

  /// 聊天控制器
  final chatController = Get.find<LiveChatController>();

  /// 初始化
  @override
  void onInit() {
    WidgetsBinding.instance!.addObserver(this);
    _deviceOrientationListener = deviceOrientationListener.listen((event) {
      if (!_isPortrait.value) {
        if (event == DeviceOrientation.landscapeRight) {
          pushController.setRenderRotation(270);
        } else if (event == DeviceOrientation.landscapeLeft) {
          pushController.setRenderRotation(90);
        }
      }
    });
    super.onInit();
    init();
  }

  /// 初始化
  @override
  void onClose() {
    WidgetsBinding.instance!.removeObserver(this);
    unsubscribeRouter();
    _deviceOrientationListener.cancel();
    stopPreview();
    stopPush();
    stopGetLoadLivePeopleCountTask();
    super.onClose();
    // 设备方向，强制竖屏
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);

    _socketStatusSubscription?.cancel();
    _socketStatusSubscription = null;

    // 调试环境手动关闭socket
    if (!kReleaseMode) {
      _socketController.stop();
    }
  }

  /// 前后台切换监听
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.inactive: // 处于这种状态的应用程序应该假设它们可能在任何时候暂停。
      case AppLifecycleState.paused: // 界面不可见，后台
      case AppLifecycleState.detached: // APP结束时调用
        stopPreview();
        break;
      case AppLifecycleState.resumed: //从后台切换前台，界面可见
        startPreview();
        break;
    }
  }

  /// 是否已绑定路由
  bool _isSubscribeRouter = false;

  /// 绑定路由
  void subscribeRouter(BuildContext context) {
    if (_isSubscribeRouter) {
      return;
    }
    _isSubscribeRouter = true;
    routerObserver.subscribe(this, ModalRoute.of(context)!);
  }

  /// 解绑路由
  void unsubscribeRouter() {
    routerObserver.unsubscribe(this);
  }

  /// 跳转到下一页
  @override
  void didPushNext() {
    if (!_isPortrait.value) {
      toggleFullScreen();
      return;
    }
  }

  /// 跳转当前页
  @override
  void didPopNext() {}

  /// 初始化控制器
  Future<void> init() async {
    // 开启socket状态监听
    _socketController.onStatus((status) {
      if (status == WBSocketStatus.signed) {
        _socketController.joinGroup(_liveStartController.chatroomData.id!);
      }
    });
    //监听红包推送  sid唯一 与上一次不一样才处理 置空商品
    var sid = 0;
    _socketController.onGiftFromGroup((old, next, json) {
      if (next.textData != null && next.sid != sid) {
        sid = next.sid ?? 0;
        try {
          if (next.textData!['giftPrice'] != null) {
            if (next.textData!['giftPrice'] == 188) {
              _liveRedEnvelopeAnimationStr(
                  'assets/images/live/redpaper/red_paper1-%s.png');
            }
            if (next.textData!['giftPrice'] == 888) {
              _liveRedEnvelopeAnimationStr(
                  'assets/images/live/redpaper/red_paper5-%s.png');
            }
          }
        } on Exception catch (e) {
          Logger().debug("onGiftFromGroup error", error: e);
        }
      }
    });
    // 开启socket
    _socketController.start();

    // 设备方向，强制竖屏
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    String licenceURL =
        'http://license.vod2.myqcloud.com/license/v1/68386ef2ae2b39a6ad14bcba4d0db39e/TXLiveSDK.licence';
    String licenceKey = '077b65c298b050aa6a239854deb689a9';
    TxLiteAvSdk.registerApp(licenceURL, licenceKey);
    pushListener.addListener(_listener);

    // 初始化IM聊天控制器
    chatController.init(_liveStartController.chatroomData.id!);

    // 计时器，获取直播间人数
    getLoadLivePeopleCount();
    startGetLoadLivePeopleCountTask();

    if (_liveStartController.chatroomData.recordingUrl != null &&
        _liveStartController.chatroomData.recordingUrl != '') {
      isOpenRecordedPlayValue = true;
    }
  }

  final _socketController = Get.find<WBSocketController>();

  /// 设备旋转监听器
  late StreamSubscription _deviceOrientationListener;

  WBSocketStatusSubscription? _socketStatusSubscription;

  /// 视图 id
  int? viewId;

  /// 视图是否初始化
  bool get isInitView => viewId != null;

  /// 推送控制器
  final pushController = TxLiteAvSdkLivePusherController();

  /// 推送控制器
  final pushListener = TxLiteAvSdkListener();

  final _liveStartController = Get.find<LiveStartPushController>();

  /// 用户信息控制器
  final _userController = Get.find<UserController>();

  /// 是否已经开始推流
  final _isStartPush = false.obs;

  ///
  bool get isStartPushValue => _isStartPush.value;

  ///
  set isStartPushValue(bool value) {
    _isStartPush(value);
  }

  /// 正在推流，还是暂停
  final _isPushOrPause = false.obs;

  ///
  bool get isPushOrPauseValue => _isPushOrPause.value;

  ///
  set isPushOrPauseValue(bool value) {
    _isPushOrPause(value);
  }

  /// 美颜类型，默认光滑
  final beautyStyle = TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_SMOOTH.obs;

  /// 美颜磨皮效果
  final beautyLevel = 6.obs;

  /// 美颜美白效果
  final whiteningLevel = 6.obs;

  /// 美颜红润效果
  final ruddyLevel = 6.obs;

  /// 群人数任务定时器
  Timer? _getLoadLivePeopleCountTimer;

  /// 请求间隔时间，5s一次
  final _requestInterval = const Duration(seconds: 30);

  /// 当前资料库推送文件
  LivePushGetFileListItem get pushFile => _pushFile.value;
  final _pushFile = LivePushGetFileListItem().obs;

  /// 设置当前资料库推送文件
  set pushFile(LivePushGetFileListItem value) => _pushFile(value);

  /// 当前商品推送文件
  LivePushProductsList get pushProducts => _pushProducts.value;
  final _pushProducts = LivePushProductsList().obs;

  /// 设置当前商品推送文件
  set pushProducts(LivePushProductsList value) => _pushProducts(value);

  /// 当前清晰度
  int get quality => _quality.value;
  final _quality =
      TxLiteAvSdkDEFVideoQuality.VIDEO_QUALITY_STANDARD_DEFINITION.obs;

  /// 设置清晰度
  set quality(int value) => _quality(value);

  /// 直播间人数
  final _livePeopleCount = 0.obs;

  ///
  int get livePeopleCountValue => _livePeopleCount.value;

  ///
  set livePeopleCountValue(int value) {
    _livePeopleCount(value);
  }

  /// 是否开启录播中
  final _isOpenRecordedPlay = false.obs;

  ///
  bool get isOpenRecordedPlayValue => _isOpenRecordedPlay.value;

  ///
  set isOpenRecordedPlayValue(bool value) {
    _isOpenRecordedPlay(value);
  }

  ///  预播列表控制器
  final livePushPreparesCtr = DSListController<LivePushPreparesList>();

  /// 录播列表控制器
  final livePushVideoListCtr = DSListController<LivePushVideoManageList>();

  ///  文件推送
  final _fileMsg = LivePushGetFileListItem().obs;

  ///  文件推送
  LivePushGetFileListItem get fileMsg => _fileMsg.value;

  ///  文件推送
  set fileMsg(LivePushGetFileListItem value) {
    _fileMsg(value);
    _fileMsg.refresh();
  }

  ///  推送商品
  final _productsMsg = LivePushProductsList().obs;

  ///  推送商品
  LivePushProductsList get productsMsg => _productsMsg.value;

  ///  推送商品
  set productsMsg(LivePushProductsList value) {
    _productsMsg(value);
    _productsMsg.refresh();
  }

  /// 直播间消息输入框
  final _liveMessageText = ''.obs;

  String get liveMessageText => _liveMessageText.value;

  set liveMessageText(String value) {
    _liveMessageText(value);
  }

  /// 直播间红包动画
  final _liveRedEnvelopeAnimationStr = ''.obs;

  String get liveRedEnvelopeAnimationStr => _liveRedEnvelopeAnimationStr.value;

  set liveRedEnvelopeAnimationStr(String value) {
    _liveRedEnvelopeAnimationStr(value);
  }

  /// 推送文件点击事件
  void onPressPushFile(LivePushGetFileListItem? item) {
    if (item != null) {
      fileMsg = item;
      productsMsg = LivePushProductsList();
    } else {
      fileMsg = LivePushGetFileListItem();
    }
  }

  /// 推送商品点击事件
  void onPressPushProducts(LivePushProductsList? item) {
    if (item != null) {
      productsMsg = item;
      fileMsg = LivePushGetFileListItem();
    } else {
      productsMsg = LivePushProductsList();
    }
  }

  DSOverlayFutureFunc? _cancelToast;

  void _listener(TxLiteAvSdkListenerType type, dynamic params) {
    if (!isInitView) {
      return;
    }
    debugPrint('LivePushController: type($type) params($params)');
    // 直播网络状态通知
    if (type == TxLiteAvSdkListenerType.onNetStatus) {}
    // 推流事件通知
    if (type == TxLiteAvSdkListenerType.onPushEvent) {
      String code = "0";
      if (params["code"] != null) {
        code = params["code"].toString();
      }
      if (code == '1002') {
        isStartPushValue = true;
        isPushOrPauseValue = true;
        _cancelToast?.call();
        DSToast.show(
            text: '开启成功，直播开始',
            position: DSToastPosition.center,
            duration: const Duration(seconds: 3));
      } else if (code == '1102') {
        isStartPushValue = false;
        isPushOrPauseValue = false;
        // DSToast.show(
        //     text: '直播结束',
        //     position: DSToastPosition.center,
        //     duration: const Duration(seconds: 3));
      }
    }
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

  /// 开始/暂停推流
  void togglePush() {
    if (!isInitView) {
      return;
    }

    // 已开始推流
    if (isStartPushValue) {
      // 推流中，暂停推流，否则恢复推流
      if (isPushOrPauseValue) {
        pausePush();
      } else {
        resumePush();
      }
      isPushOrPauseValue = !isPushOrPauseValue;
    }
    // 未开始推流
    else {
      // 是否正在播放录播视频
      if (isOpenRecordedPlayValue) {
        DSDialog.show(
          titleText: '开启直播提示',
          messageText: '目前正在播放录播中，确定关闭录播开启直播吗？',
          cancelText: '取消',
          confirmText: '确定',
          onConfirm: stopPlayStartPush,
        );
      } else {
        startPushPrepare();
      }
    }
  }

  /// 如果开启了播放录播视频，先关闭才能开启直播
  void stopPlayStartPush() async {
    // 停止播放源，再播放
    final stopPlay = await stopPlayRecording(_liveStartController.chatroomId);
    if (stopPlay != null) {
      /// 等于-1时不需要再做提示
      if (_liveStartController.chatroomData.timePack == -1) {
        startPushOnConfirm();
      } else {
        startPushPrepare();
      }
    }
  }

  /// 判断该主播是否受直播时长限制 -1不需要，大于-1需要
  void startPushPrepare() {
    if (_liveStartController.chatroomData.timePack == -1) {
      DSDialog.show(
        titleText: '直播开始提示',
        messageText: '是否开始直播?',
        confirmText: '开始直播',
        onConfirm: startPushOnConfirm,
      );
    } else {
      DSDialog.show(
        titleText: '直播时长通知',
        messageText:
            "当前您的直播时长总计${_liveStartController.liveTotaTimeStr}已使用时长${_liveStartController.liveUseTimeStr},剩余时长${_liveStartController.liveRemaiTimeStr}",
        confirmText: '继续开播',
        onConfirm: startPushOnConfirm,
      );
    }
  }

  /// 确定开始直播
  void startPushOnConfirm() {
    // 开始推流
    startPush();
    _cancelToast = DSToast.show(
        type: DSToastType.loading,
        duration: const Duration(seconds: 3),
        text: '开启中...');
  }

  /// 开始推流
  void startPush() {
    if (!isInitView) {
      return;
    }
    pushController.startPush(_liveStartController.pushUrl);
  }

  /// 停止推流
  void stopPush() {
    if (!isInitView) {
      return;
    }
    pushController.stopPush();
    isStartPushValue = false;
    isPushOrPauseValue = false;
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

  /// 切换前后摄像头
  void switchCamera() {
    if (!isInitView) {
      return;
    }
    pushController.switchCamera();
  }

  /// 是否开启获取观看人数任务
  bool _startGetLoadLivePeopleCountTaskLock = false;

  /// 开启获取观看人数任务
  Future<void> startGetLoadLivePeopleCountTask() async {
    stopGetLoadLivePeopleCountTask();
    _getLoadLivePeopleCountTimer = Timer.periodic(_requestInterval, (_) {
      if (!_startGetLoadLivePeopleCountTaskLock) {
        getLoadLivePeopleCount().then((_) {
          _startGetLoadLivePeopleCountTaskLock = true;
        });
      }
    });
  }

  /// 停止获取观看人数任务
  Future<void> stopGetLoadLivePeopleCountTask() async {
    _getLoadLivePeopleCountTimer?.cancel();
    _getLoadLivePeopleCountTimer = null;
    _startGetLoadLivePeopleCountTaskLock = false;
  }

  /// 请求预播列表
  Future<DSListRequestNetworkResult<LivePushPreparesList>>
      getRequestRecordingPrecast(
    int _pageIndex,
  ) async {
    final result = await getRecordingPrecast(
      _pageIndex,
      20,
      _liveStartController.chatroomData.id ?? '',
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

  /// 获取直播间商品列表
  Future<DSListRequestNetworkResult<LivePushProductsList>>
      getRequestInrewardPage(
    int _pageIndex,
    String? typeCode,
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

  /// 是否竖屏
  bool get isPortrait => _isPortrait.value;
  final _isPortrait = true.obs;

  /// 切换横竖屏
  Future<void> toggleFullScreen() async {
    if (!_isPortrait.value) {
      /// 设备方向，强制竖屏
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
      pushController.setRenderRotation(0);
    } else {
      /// 设备方向，强制横屏
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      pushController.setRenderRotation(90);
    }
    _isPortrait(!_isPortrait.value);
  }

  /// 关闭直播间
  Future<void> closePushRoom() async {
    if (!_isPortrait.value) {
      toggleFullScreen();
      return;
    }
    if (!_isStartPush.value) {
      Get.back<void>();
      return;
    }
    final _text = _isRecording.value ? '您正在录制视频中，' : '';
    DSDialog.show(
      titleText: '关闭直播提示',
      messageText: "$_text是否关闭直播?",
      confirmText: '确定',
      onConfirm: () {
        stopPreview();
        stopPush();
        Get.back<void>();
      },
    );
  }

  /// 改变美颜
  Future<void> changeBeauty({
    int? style,
    int? beautyLV,
    int? whiteningLV,
    int? ruddyLV,
  }) async {
    final _beautyStyle = style ?? beautyStyle.value;
    final _beautyLevel = beautyLV ?? beautyLevel.value;
    final _whiteningLevel = whiteningLV ?? whiteningLevel.value;
    final _ruddyLevel = ruddyLV ?? ruddyLevel.value;
    if (style != null && style != beautyStyle.value) {
      beautyStyle(style);
    }
    if (beautyLV != null && beautyLV != beautyLevel.value) {
      beautyLevel(beautyLV);
    }
    if (whiteningLV != null && whiteningLV != whiteningLevel.value) {
      whiteningLevel(whiteningLV);
    }
    if (ruddyLV != null && ruddyLV != ruddyLevel.value) {
      ruddyLevel(ruddyLV);
    }
    try {
      pushController.setBeautyFilter(
        _beautyStyle,
        beautyLevel: _beautyLevel,
        whiteningLevel: _whiteningLevel,
        ruddyLevel: _ruddyLevel,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'changeBeauty',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 改变清晰度
  Future<bool> changeQuality(int value) async {
    if (value >= TxLiteAvSdkDEFVideoQuality.VIDEO_QUALITY_STANDARD_DEFINITION &&
        value <=
            TxLiteAvSdkDEFVideoQuality.VIDEO_QUALITY_LINKMIC_SUB_PUBLISHER) {
      pushController.setVideoQuality(value);
      _quality(value);
      return true;
    }
    return false;
  }

  /// 获取资料库分页列表
  Future<DSListRequestNetworkResult<LivePushGetFileListItem>> getFilePagingList(
      int pageIndex) async {
    if (_userController.userId == null) {
      return DSListRequestNetworkResult<LivePushGetFileListItem>(data: []);
    }
    final _result = await getLivePushFileList(
      userId: _userController.userId!,
      index: pageIndex,
    );

    return DSListRequestNetworkResult(
      noMore: !(_result.isDataValid && _result.data!.isNotEmpty),
      data: _result.data ?? [],
    );
  }

  /// 请求录播视频列表
  Future<DSListRequestNetworkResult<LivePushVideoManageList>>
      getRequestVideoManage(
    int _pageIndex,
  ) async {
    final result = await getgetVideoManage(
      _pageIndex,
      20,
      _liveStartController.chatroomData.id ?? '',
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

  /// 请求直播间账户列表
  Future<DSListRequestNetworkResult<LivePushAccountManageList>>
      getRequestAccountManage(
    int _pageIndex,
  ) async {
    final result = await getAccountManage(
      _pageIndex,
      20,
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

  /// 是否录制中
  bool get isRecording => _isRecording.value;
  final _isRecording = false.obs;

  /// 开始录制时间戳
  int _startRecordingTimeOffset = DateTime.now().millisecondsSinceEpoch;

  /// 录制此时，最大5次
  // int _recordingCount = 0;

  /// 切换录制
  Future<void> toggleRecording({
    bool countdownFinished = false,
    bool forceStop = false,
  }) async {
    // 倒计时结束，自动录制
    if (countdownFinished) {
      await stopRecordingTask();
      await startRecordingTask();
      return;
    }
    if (isRecording) {
      /// 小于10s
      if (!forceStop &&
          DateTime.now().isBefore(
              DateTime.fromMillisecondsSinceEpoch(_startRecordingTimeOffset)
                  .add(const Duration(seconds: 10)))) {
        DSDialog.show(
          titleText: '直播录制提示',
          messageText: '录制时长必须大于10s，否则无法生成视频文件，是否结束录制?',
          cancelText: '继续录制',
          confirmText: '确定结束',
          onConfirm: stopRecordingTask,
        );
        return;
      }
      await stopRecordingTask();
    } else {
      await startRecordingTask();
    }
    return;
  }

  /// 开启录制任务
  Future<bool> startRecordingTask() async {
    // if (_recordingCount >= 5) {
    //   DSToast.show(text: '您的视频录制已达上限');
    //   return false;
    // }

    final _template = _liveStartController.getRecordingMP4Template();
    if (_template == null || _template.templateId == null) {
      DSToast.show(text: '录制模板错误');
      return false;
    }

    final _chatroomData = _liveStartController.chatroomData;
    ApiClientResult<void>? _result;
    final _cancelToast = DSToast.show(type: DSToastType.loading);
    try {
      _result = await startRecordingTaskService(
        templateId: _template.templateId.toString(),
        chatroomId: _chatroomData.id!,
        fileName: _chatroomData.description ?? _chatroomData.name,
        fileBg: _chatroomData.bgUrl,
      );
      if (_result != null && _result.success) {
        await _cancelToast();
        DSToast.show(text: '开启录制成功');
        _isRecording(true);
        _startRecordingTimeOffset = DateTime.now().millisecondsSinceEpoch;
        // _recordingCount += 1;
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'startRecordingTask',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _cancelToast();
    DSToast.show(text: _result?.message ?? '开启录制失败');
    return false;
  }

  /// 停止录制任务
  Future<bool> stopRecordingTask() async {
    final _chatroomData = _liveStartController.chatroomData;
    ApiClientResult<void>? _result;
    final _cancelToast = DSToast.show(type: DSToastType.loading);
    try {
      _result = await stopRecordingTaskService(
        chatroomId: _chatroomData.id!,
      );
      if (_result != null && _result.success) {
        await _cancelToast();
        _isRecording(false);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'stopRecordingTask',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _cancelToast();
    DSToast.show(text: _result?.message ?? '停止录制失败');
    return false;
  }

  /// 新增与编辑预播
  Future<bool?> getLoadAddandEditorPrepare(
      {required String title,
      required String bgUrl,
      required int beginTime,
      String? chatroomId,
      String? id}) async {
    try {
      final _result = await getAddandEditorPrepare(
          title: title,
          bgUrl: bgUrl,
          beginTime: beginTime,
          chatroomId: chatroomId,
          id: id);
      if (_result) {
        livePushPreparesCtr.silentRefresh();
        Get.back<dynamic>();
        // return true;
      }
      return false;
    } catch (error, stackTrace) {
      Logger().debug(
        'getLoadAddandEditorPrepare',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 删除预播
  Future<bool?> getLoadDeletePrepare(String id, int index) async {
    try {
      final _result = await getDeletePrepare(id);
      if (_result) {
        // livePushPreparesCtr.removeAt(index);
        livePushPreparesCtr.silentRefresh();
        // return true;
      }
      return false;
    } catch (error, stackTrace) {
      Logger().debug(
        'getLoadDeletePrepare',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 分转元
  String fen2Yuan(int fen, {bool ellipsis = true}) {
    final num res = fen / 100;
    if (ellipsis) {
      return res.toString();
    } else {
      return res.toString();
    }
  }

  /// 获取直播间人数
  Future<void> getLoadLivePeopleCount() async {
    try {
      if (_liveStartController.chatroomData.id != null) {
        final _result = await getLivePeopleCount(
            _liveStartController.chatroomData.id.toString());
        if (_result != null && _result.result && _result.data != null) {
          _livePeopleCount(_result.data as int);
        }
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getLoadLivePeopleCount',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 编辑录播
  void requestLiveRecordingFile(
      String fileId, String fileName, String fileBg) async {
    try {
      final _result = await postLiveRecordingFile(
        fileId,
        fileName,
        fileBg,
      );
      livePushVideoListCtr.silentRefresh();
      // livePushVideoListCtr.removeAt(1,null);
      DSToast.show(text: _result?.message ?? "保存失败!");
    } catch (error, stackTrace) {
      Logger().debug(
        'postUpdateChatroomInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 删除录播
  void deleteRecordingFile(String fileId) async {
    try {
      final _result = await postLiveRecordingDelete(
        fileId,
      );
      DSToast.show(text: _result?.message ?? "删除失败!");
      if (_result != null && _result.result) {
        livePushVideoListCtr.silentRefresh();
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'postLiveRecordingDelete',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 设置视频为播放源
  Future<bool?> setPlayRecording(String chatroomId, String fileId,
      String recordingUrl, LivePushVideoManageList? videoItem) async {
    try {
      if (isStartPushValue) {
        DSDialog.show(
          titleText: '开启录播提示',
          messageText: '当前正在直播中，是否确定关闭直播并开启录播?',
          cancelText: '取消',
          confirmText: '确定',
          onConfirm: () {
            stopPush();
            startPlayRecording(chatroomId, fileId, recordingUrl, videoItem);
          },
        );
      } else {
        startPlayRecording(chatroomId, fileId, recordingUrl, videoItem);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'setRecordingSetPlay',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 停止推流并开启录播
  Future<bool?> startPlayRecording(String chatroomId, String fileId,
      String recordingUrl, LivePushVideoManageList? videoItem) async {
    try {
      // 先停止，再播放
      final stopPlay = await stopPlayRecording(chatroomId);
      if (stopPlay != null) {
        // 停止成功，开始播放录播
        final _result =
            await postLiveRecordingSetPlay(chatroomId, fileId, recordingUrl);
        if (_result != null && _result.result) {
          // 标记已开启播放录播视频
          isOpenRecordedPlayValue = true;
          // 直播间封面与标题要与录播视频一致
          if (videoItem != null) {
            if (videoItem.fileName != null) {
              _liveStartController.liveText = videoItem.fileName!;
            }
            if (videoItem.fileBg != null) {
              _liveStartController.liveImage = videoItem.fileBg!;
            }
            _liveStartController.requestUpdateChatroomInfo();
          }
        }
        DSToast.show(text: _result?.message ?? "");
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'startPlayRecording',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 停止播放源
  Future<bool?> stopPlayRecording(String chatroomId) async {
    try {
      final _result = await postLiveRecordingStopPlay(chatroomId);
      if (_result != null && _result.result) {
        isOpenRecordedPlayValue = false;
        return true;
      } else {
        DSToast.show(text: _result?.message ?? "");
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'setRecordingSetPlay',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 语音播放控制器
  FlutterSoundPlayer? voicePlayer =
      FlutterSoundPlayer(logLevel: logger.Level.nothing);

  /// 语音录制控制器
  FlutterSoundRecorder? voiceRecorder =
      FlutterSoundRecorder(logLevel: logger.Level.nothing);

  /// 语音播放控制器是否初始化
  bool get isVoicePlayerInit => _isVoicePlayerInit.value;
  final _isVoicePlayerInit = false.obs;

  /// 语音录制控制器是否初始化
  bool get isVoiceRecorderInit => _isVoiceRecorderInit.value;
  final _isVoiceRecorderInit = false.obs;

  /// 音频格式
  final _voiceCodec = Codec.aacADTS;

  /// 开始播放语音
  Future<Duration?> startPlayVoice({
    String? localPath,
    String? remotePath,
    TWhenFinished? whenFinished,
  }) async {
    /// TODO 请求系统权限
    if (_isVoicePlayerInit.value) {
      try {
        if (!voicePlayer!.isStopped) {
          await stopPlayVoice();
        }
        Uint8List? _data;
        if (localPath != null) {
          final _file = File(localPath);
          if (await _file.exists()) {
            _data = await _file.readAsBytes();
          }
        }
        return voicePlayer!.startPlayer(
          fromURI: _data != null && _data.isNotEmpty ? null : remotePath,
          fromDataBuffer: _data,
          codec: _voiceCodec,
          whenFinished: whenFinished,
        );
      } catch (error, stackTrace) {
        Logger().debug(
          'startPlayVoice',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 停止播放语音
  Future<void> stopPlayVoice() async {
    try {
      return voicePlayer!.stopPlayer();
    } catch (error, stackTrace) {
      Logger().debug(
        'stopPlayVoice',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
