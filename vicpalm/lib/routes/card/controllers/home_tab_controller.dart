import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:flutter/material.dart';

/// 控制器
class HomeTabController extends GetxController {
  /// 初始化
  HomeTabController();

  late AnimationController _animationController;

  late Animation _animation;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 跳转到浏览记录
  void jumpBrowsingRecords() {
    Get.toNamed<dynamic>(CardPageKeys.browsingRecords);
  }

  /// 跳转到搜索
  void jumpSearch() {}

  ///跳转到申请名片
  void jumpApplyCard() {}

  ///跳转到扫一扫
  void jumpScan() {}
}
