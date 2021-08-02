import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_grid_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_switch_response_entity.dart';
import 'package:flutter/widgets.dart';

import '../services/user_service.dart';

/// 控制器
class UserController extends GetxController
    with UserService, UserGripController {
  /// 构造
  UserController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    // todo： 做测试，学习，要删除的
    _currentMerchantInfo(SwitchMerchantData(
      checkInET: userInfo.merchants?[0].checkInET,
      canUpdate: userInfo.merchants?[0].canUpdate,
      code: userInfo.merchants?[0].code,
      role: userInfo.merchants?[0].role,
      headimg: userInfo.merchants?[0].headimg,
      clerkId: userInfo.merchants?[0].checkInET,
      official: userInfo.merchants?[0].official,
      permission: userInfo.merchants?[0].permission,
      tagName: userInfo.merchants?[0].tagName,
      userId: userInfo.merchants?[0].userId,
      tagCodeBig: userInfo.merchants?[0].tagCodeBig,
      checkInST: userInfo.merchants?[0].checkInST,
      name: userInfo.merchants?[0].name,
      merchantType: userInfo.merchants?[0].merchantType,
      status: userInfo.merchants?[0].status,
    ));
    initWidgetBinding();
  }

  /// 滑动构造函数实例化
  final _scrollController = ScrollController();

  /// 滑动控制器
  ScrollController get scrollController => _scrollController;

  /// 初始化切换企业位置的坐标点Y
  late double _switchMerchantDy = 0;

  /// 切换企业部分的Y坐标点
  static final _keyBySwitchMerchant = GlobalKey();

  /// 获取苹果刘海屏幕的高度
  final _hairBigLakeHeight = 30.0.obs;

  /// 外部获取筛选栏的高度
  double get hairBigLakeHeight => _hairBigLakeHeight.value;

  /// 设置筛选栏的高度
  set hairBigLakeHeight(double value) {
    _hairBigLakeHeight(value);
  }

  /// 当前选择的企业信息
  final _currentMerchantInfo = SwitchMerchantData().obs;

  ///
  SwitchMerchantData get currentMerchantInfo => _currentMerchantInfo.value;

  ///
  GlobalKey get keyBySwitchMerchant => _keyBySwitchMerchant;

  /// 是否展示切换企业控件
  final _isShowSwitchMerchantList = false.obs;

  ///
  bool get isShowSwitchMerchantList => _isShowSwitchMerchantList.value;

  /// 赋值
  set isShowSwitchMerchantList(bool value) {
    _isShowSwitchMerchantList(value);
  }

  /// 下拉刷新
  Future onRefresh() async {
    await Future.delayed(const Duration(seconds: 2), () {
      // ignore: avoid_print
      return true;
    });
    return true;
  }

  /// 获取工作台切换企业距离顶部的高度
  void initWidgetBinding() {
    WidgetsBinding.instance!.addPostFrameCallback((Duration timeStamp) {
      initScrollController();
    });
  }

  /// 初始化企业切换的坐标点
  void initScrollController() {
    final RenderBox renderBox =
        // ignore: cast_nullable_to_non_nullable
        _keyBySwitchMerchant.currentContext!.findRenderObject() as RenderBox;
    _switchMerchantDy = renderBox.localToGlobal(Offset.zero).dy;
  }

  /// 滑动到企业切换位置
  Future<void> onPressScrollToSwitchMerchant() async {
    final double earthierHeight = 44 + _hairBigLakeHeight.value;
    await _scrollController.animateTo(_switchMerchantDy - earthierHeight,
        duration: const Duration(milliseconds: 200), curve: Curves.decelerate);
  }

  /// 弹出选择企业List
  void onPressPopSwitchMerchantList() {
    // _isShowSwitchMerchantList.value = true;
    _isShowSwitchMerchantList(!_isShowSwitchMerchantList.value);
  }

  /// 用户 id
  String? get userId => userInfo.id;
}
