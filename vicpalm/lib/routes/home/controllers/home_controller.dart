import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_text_font_page.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/pages/sign_in_wechat.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_iconfont_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/user_tab_page.dart';

/// 控制器
class HomeController extends GetxController {
  /// 构造
  HomeController();

  /// 标签活动下标
  final _currentIndex = 0.obs;

  /// 标签页列表
  final List<Widget> tabBarViewList = [
    const HomeTabPage(),
    const CardHomeTabPage(),
    const IMHomeTabPage(),
    const UserHomeTabPage(),
    const HomeTabIconfontPage(),
    const HomeTabTextFontPage(),
    const SignInWechatPage(),
  ].obs;

  /// 标签栏列表
  final tabBarList = <BottomNavigationBarItem>[
    const BottomNavigationBarItem(label: '首页', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '名片', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '消息', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '我的', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '图标集', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '字体', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '登录', icon: Icon(Icons.home)),
  ].obs;

  /// 初始化
  Future<void> init() async {}

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 设置活动下标
  set currentIndex(int newValue) {
    _currentIndex(newValue);
  }

  /// 获取活动下标
  int get currentIndex => _currentIndex.value;
}
