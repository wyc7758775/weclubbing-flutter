import 'package:flutter/widgets.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 工作台图标常量
class UserWrapController extends GetxController {
  /// 初始化
  UserWrapController();

  final _scrollController = ScrollController();

  /// 初始化切换企业位置的坐标点Y
  late double _switchMerchantDy;

  /// 切换企业部分的Y坐标点
  final GlobalKey _keyBySwitchMerchant = GlobalKey();

  /// 当前滚动条的位置坐标点
  final _currentOffset = 0.0.obs;

  // /// 透明纸
  // double _toolbarOpacity = 0;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance!.addPostFrameCallback((Duration timeStamp) {
      initScrollController();
    });
    _scrollController.addListener(() {
      // double t = _scrollController.offset / 2;
      // if (t < 0.0) {
      //   t = 0.0;
      // } else if (t > 1.0) {
      //   t = 1.0;
      // }
      // setState(() {
      //   _toolbarOpacity = t;
      // });

      _currentOffset.value = _scrollController.offset;
    });
  }

  ///
  GlobalKey get keyBySwitchMerchant => _keyBySwitchMerchant;

  /// 滑动控制器
  ScrollController get scrollController => _scrollController;

  ///
  double get currentOffset => _currentOffset.value;

  /// 初始化企业切换的坐标点
  void initScrollController() {
    final RenderBox renderBox =
        _keyBySwitchMerchant.currentContext!.findRenderObject() as RenderBox;
    _switchMerchantDy = renderBox.localToGlobal(Offset.zero).dy;
  }

  /// 滑动到企业切换位置
  void onPressScrollToSwitchMerchant() {
    _scrollController.animateTo(_switchMerchantDy,
        duration: const Duration(milliseconds: 100), curve: Curves.decelerate);
  }

  /// icon点击判断
  void handlePress([String? e]) {
    // ignore: avoid_print
    print(e);
  }

  /// 我的店铺
  List<DSGridItem> iconInMyStore() {
    return [
      DSGridItem(
        text: "开始直播",
        icon: DSIcons.photoO,
        onPress: () {
          // ignore: avoid_print
          // print('开始直播');
          handlePress('开始直播');
        },
      ),
      DSGridItem(
        text: "商品管理",
        icon: DSIcons.photoO,
        badge: "99",
        onPress: () {
          // ignore: avoid_print
          // print('开始直播');
          handlePress('商品管理');
        },
      ),
      DSGridItem(
        text: "订单管理",
        badge: "9",
        icon: DSIcons.photoO,
        onPress: () {
          // ignore: avoid_print
          // print('开始直播');
          handlePress('订单管理');
        },
      ),
      DSGridItem(
        text: "货源管理",
        badge: "93",
        icon: DSIcons.photoO,
        onPress: () {
          // ignore: avoid_print
          // print('开始直播');
          handlePress('货源管理');
        },
      ),
    ];
  }

  /// 当前自己企业的其他管理
  List<DSGridItem> iconInMerchantManage() {
    return [
      DSGridItem(
        text: "代理管理",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "业务团队",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "资料库",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "企业展示",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "发布动态",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "企业信息",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "运费模版",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "订单核销",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }

  /// 我的订单
  List<DSGridItem> iconInOrder() {
    return [
      DSGridItem(
        text: "待支付",
        icon: DSIcons.photoO,
        badge: "9",
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "待核销",
        icon: DSIcons.photoO,
        badge: "99",
        onPress: handlePress,
      ),
      DSGridItem(
        text: "待发货",
        badge: "9",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "待收获",
        badge: "93",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "售后",
        badge: "3",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }

  /// 我的推广
  List<DSGridItem> iconInSprese() {
    return [
      DSGridItem(
        text: "推广收益",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "推广管理",
        icon: DSIcons.photoO,
        dot: true,
        onPress: handlePress,
      )
    ];
  }

  /// 帮助中心
  List<DSGridItem> iconInHelp() {
    return [
      DSGridItem(
        text: "企业续费",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "增值服务",
        icon: DSIcons.photoO,
        badge: "增值",
        onPress: handlePress,
      ),
      DSGridItem(
        text: "企业搜索",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "合同协议",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }

  /// 资讯广场
  List<DSGridItem> iconInMarket() {
    return [
      DSGridItem(
        text: "货源广场",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "企业照片",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "掌创推荐",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }

  /// 解决方案
  List<DSGridItem> iconInSolution() {
    return [
      DSGridItem(
        text: "学习园地",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "企业标杆",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "企业排名",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "版本更新",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }
}
