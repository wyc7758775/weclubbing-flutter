import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/scan/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/scan/page/scan.dart';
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

  /// 跳转到名片搜索
  void jumpCardSearch({
    int index = 0,
  }) {
    if (index == 0) {
      Get.toNamed<dynamic>(CardPageKeys.cardSearch);
    } else if (index == 1) {
      Get.toNamed<dynamic>(CardPageKeys.addressBookSearch);
    }
  }

  ///跳转到成为合伙人
  void jumpPartner() {
    Get.toNamed<dynamic>(CardPageKeys.partnerSearch);
  }

  ///跳转到关联企业
  void jumpAssociate() {
    Get.toNamed<dynamic>(CardPageKeys.associateSearch);
  }

  ///跳转到扫一扫
  void jumpScan() {
    Scan.show();
  }
}
