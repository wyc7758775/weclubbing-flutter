import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import 'package:weclubbing/commons/theme/base_theme_config.dart';
import 'package:weclubbing/commons/theme/dark_theme_config.dart';
import 'package:weclubbing/commons/theme/light_theme_config.dart';
import 'package:weclubbing/commons/theme/util.dart';

/// 自定义主题类型(ThemeMode)
enum AppThemeMode {
  /// 跟随系统主题
  system,

  /// 亮色主题
  light,

  /// 暗黑主题
  dart
}

/// 自定义主题
class AppTheme {
  /// 当前主题
  final AppThemeMode mode;

  /// 初始化
  AppTheme({
    this.mode = AppThemeMode.system,
  });

  /// 亮色主题配置
  static final BaseThemeConfig lightThemeConfig = LightThemeConfig();

  /// 亮色主题数据
  static final ThemeData lightTheme = resolveThemeData(
    lightThemeConfig,
  );

  /// 暗黑主题配置
  static final BaseThemeConfig darkThemeConfig = DarkThemeConfig();

  /// 暗黑主题
  static final ThemeData darkTheme = resolveThemeData(
    darkThemeConfig,
  );

  /// 默认主题模型
  ThemeMode get defaultThemeMode => ThemeMode.light;

  /// 当前主题模型
  ThemeMode get themeMode {
    ThemeMode themeMode;
    switch (mode) {
      case AppThemeMode.system:
        themeMode = ui.window.platformBrightness == Brightness.light
            ? ThemeMode.light
            : ThemeMode.dark;
        break;
      case AppThemeMode.light:
        themeMode = ThemeMode.light;
        break;
      case AppThemeMode.dart:
        themeMode = ThemeMode.dark;
        break;
    }
    return themeMode;
  }

  /// 当前主题数据
  ThemeData get themeData {
    ThemeData themeData;
    switch (mode) {
      case AppThemeMode.system:
        themeData = ui.window.platformBrightness == Brightness.light
            ? lightTheme
            : darkTheme;
        break;
      case AppThemeMode.light:
        themeData = lightTheme;
        break;
      case AppThemeMode.dart:
        themeData = darkTheme;
        break;
    }
    return themeData;
  }

  /// 默认主题数据
  ThemeData get defaultThemeData => lightTheme;
}
