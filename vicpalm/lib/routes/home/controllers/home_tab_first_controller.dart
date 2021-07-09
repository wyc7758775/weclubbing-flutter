import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/message/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/home_tab_page.dart';

/// 控制器
class HomeTabFirstController extends GetxController {
  /// 构造
  HomeTabFirstController();

  /// 标签活动下标
  final _currentIndex = 0.obs;

  /// 商品列表分类
  final _classIndex = 0.obs;

  final _goodsList = <String>[].obs;

  List<String> get goodsList => _goodsList;

  void addGoods(String str){
    _goodsList.add(str);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {}

  /// 设置活动下标
  set currentIndex(int newValue) {
    _currentIndex(newValue);
  }

  /// 获取活动下标
  int get currentIndex => _currentIndex.value;

  int get classIndex => _classIndex.value;

  set classIndex(int value) {
    _classIndex(value);
  }

}
