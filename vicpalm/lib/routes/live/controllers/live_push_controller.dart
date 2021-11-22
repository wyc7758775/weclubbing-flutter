import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/device_orientation/device_orientation.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepare_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/pages/live_push_child/live_push_products_page.dart';
import 'package:com_weclubbing_vicpalm/routes/live/services/service.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:tx_lite_av_sdk/tx_lite_av_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

import 'live_start_controller.dart';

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
    with LiveService, WidgetsBindingObserver {
  /// 初始化
  LivePushController();

  /// 设备旋转监听器
  late StreamSubscription _deviceOrientationListener;

  /// 初始化
  @override
  void onInit() {
    WidgetsBinding.instance!.addObserver(this);
    _deviceOrientationListener = deviceOrientationListener.listen((event) {
      if (!isPortrait.value) {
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
    _deviceOrientationListener.cancel();
    stopPreview();
    super.onClose();
    // 设备方向，强制竖屏
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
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

  /// 初始化控制器
  Future<void> init() async {
    /// 设备方向，强制竖屏
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    String licenceURL =
        'http://license.vod2.myqcloud.com/license/v1/68386ef2ae2b39a6ad14bcba4d0db39e/TXLiveSDK.licence';
    String licenceKey = '077b65c298b050aa6a239854deb689a9';
    TxLiteAvSdk.registerApp(licenceURL, licenceKey);
    pushListener.addListener(_listener);

    /// 获取直播间商品列表分类
    requestCompanyGoodsTypeList();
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

  List<CompanyGoodsTypeList> typeList = [];

  /// 是否已经开始推流
  final _isStartPush = false.obs;

  ///
  bool get isStartPushValue => _isStartPush.value;

  ///
  set isStartPushValue(bool value) {
    _isStartPush(value);
  }

  /// 正在推流，还是暂停
  final _isPush = false.obs;

  ///
  bool get isPushValue => _isPush.value;

  ///
  set isPushValue(bool value) {
    _isPush(value);
  }

  /// 页码
  final goodsListController = DSListController<LivePushProductsList>();

  /// 直播间商品标签拦
  final _tabBarList = <Widget>[].obs;

  List<Widget> get tabBarList => _tabBarList;

  set tabBarList(List<Widget> list) {
    _tabBarList(list);
  }

  /// 直播间商品标签页
  final _tabBarViewList = <Widget>[].obs;

  List<Widget> get tabBarViewList => _tabBarViewList;

  set tabBarViewList(List<Widget> list) {
    _tabBarViewList(list);
  }

  /// 标签索引
  final _tabIndex = 0.obs;

  int get tabIndex => _tabIndex.value;

  set tabIndex(int value) {
    _tabIndex(value);
    goodsListController.silentRefresh();
  }

  /// 直播间商品列表分类标签数组
  final _tabList = <CompanyGoodsTypeList>[].obs;

  List<CompanyGoodsTypeList> get tabList => _tabList;

  set tabList(List<CompanyGoodsTypeList> val) {
    _tabList(val);
  }

  /// 美颜类型，默认光滑
  final beautyStyle = TxLiteAvSdkDEFBeautyStyle.BEAUTY_STYLE_SMOOTH.obs;

  /// 美颜磨皮效果
  final beautyLevel = 6.obs;

  /// 美颜美白效果
  final whiteningLevel = 6.obs;

  /// 美颜红润效果
  final ruddyLevel = 6.obs;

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
      categoryCode: typeCode,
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

  /// 获取直播间分类标签数组
  void requestCompanyGoodsTypeList() async {
    CompanyGoodsType? companyGoodsType = await getCompanyGoodsTypeList(
        merchantCode: _userController.userInfo.merchantCode ?? '');
    if (companyGoodsType != null) {
      final CompanyGoodsTypeList all = CompanyGoodsTypeList();
      int count = 0;
      for (var temp in companyGoodsType.typeList) {
        count += temp.count ?? 0;
      }
      all.name = "全部商品";
      all.count = count;
      companyGoodsType.typeList.insert(0, all);
      _tabList(companyGoodsType.typeList);
      for (var i = 0; i < companyGoodsType.typeList.length; i++) {
        _tabBarList.add(DSTabBarTab(text: companyGoodsType.typeList[i].name));
        _tabBarViewList.add(
            LivePushProductsPage(typeCode: companyGoodsType.typeList[i].code));
      }
    }
  }

  /// 是否竖屏
  final isPortrait = true.obs;

  /// 切换横竖屏
  Future<void> toggleFullScreen() async {
    if (!isPortrait.value) {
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
    isPortrait(!isPortrait.value);
  }

  /// 关闭直播间
  Future<void> closePushRoom() async {
    DSDialog.show(
      titleText: '提示',
      messageText: "是否关闭直播间",
      confirmText: '确定',
      onConfirm: () {
        if (!isPortrait.value) {
          toggleFullScreen();
          return;
        }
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
    } on Exception catch (e) {
      Logger().debug(
        'getEventTypes',
        error: e,
      );
    }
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
}
