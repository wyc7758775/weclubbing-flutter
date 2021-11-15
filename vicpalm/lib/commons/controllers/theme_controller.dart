import 'package:flutter/material.dart';
import 'package:screen_adapter/screen_adapter.dart';

import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 屏幕适配控制器
class ThemeController extends GetxController {
  /// 构造
  ThemeController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {}

  final _isDark = false.obs;

  final _primaryColor = Colors.blue.obs;

  final _themeData = ThemeData(
          brightness: Brightness.light,
          primaryColor: Colors.blue,
          platform: TargetPlatform.iOS,
          visualDensity: VisualDensity.adaptivePlatformDensity)
      .obs;

  /// 修改模式
  void switchTheme({bool isDark = false}) {
    _isDark(isDark);
    _themeData(ThemeData(
        brightness: _isDark.value ? Brightness.dark : Brightness.light,
        primaryColor: _primaryColor.value,
        visualDensity: VisualDensity.adaptivePlatformDensity));
  }

  ThemeData get themeData => _themeData.value;

  set themeData(ThemeData value) {
    _themeData(value);
  }

  bool get isDark => _isDark.value;

  set isDark(bool value) {
    _isDark(value);
  }

  MaterialColor get primaryColor => _primaryColor.value;

  set primaryColor(MaterialColor value) {
    _primaryColor(value);
    ThemeData dat = _themeData.value.copyWith(primaryColor: value);
    _themeData(dat);
  }
}
