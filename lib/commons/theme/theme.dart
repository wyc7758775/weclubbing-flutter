import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import 'package:weclubbing/commons/theme/theme_config.dart';
import 'package:weclubbing/commons/theme/dark_theme_config.dart' as dark;
import 'package:weclubbing/commons/theme/light_theme_config.dart' as light;
import 'package:weclubbing/commons/theme/util.dart';

/// 自定义主题类型(ThemeMode)
enum CustomThemeMode {
  /// 跟随系统主题
  system,

  /// 亮色主题
  light,

  /// 暗黑主题
  dart
}

/// 自定义主题
class CustomTheme {
  /// 当前主题
  final CustomThemeMode mode;

  /// 初始化
  CustomTheme({
    this.mode = CustomThemeMode.system,
  });

  /// 亮色主题配置
  static final ThemeConfig lightThemeConfig = light.lightThemeConfig;

  /// 亮色主题数据
  static final ThemeData lightTheme = resolveThemeData(
    lightThemeConfig,
  );

  /// 暗黑主题配置
  static final ThemeConfig darkThemeConfig = dark.darkThemeConfig;

  /// 暗黑主题
  static final ThemeData darkTheme = resolveThemeData(
    darkThemeConfig,
  );

  /// 默认主题模型
  ThemeMode get defaultThemeMode => ThemeMode.light;

  /// 当前主题配置
  ThemeConfig get themeConfig {
    ThemeConfig themeConfig;
    switch (mode) {
      case CustomThemeMode.system:
        themeConfig = ui.window.platformBrightness == Brightness.light
            ? lightThemeConfig
            : darkThemeConfig;
        break;
      case CustomThemeMode.light:
        themeConfig = lightThemeConfig;
        break;
      case CustomThemeMode.dart:
        themeConfig = darkThemeConfig;
        break;
    }
    return themeConfig;
  }

  /// 当前主题模型
  ThemeMode get themeMode {
    ThemeMode themeMode;
    switch (mode) {
      case CustomThemeMode.system:
        themeMode = ui.window.platformBrightness == Brightness.light
            ? ThemeMode.light
            : ThemeMode.dark;
        break;
      case CustomThemeMode.light:
        themeMode = ThemeMode.light;
        break;
      case CustomThemeMode.dart:
        themeMode = ThemeMode.dark;
        break;
    }
    return themeMode;
  }

  /// 当前主题数据
  ThemeData get themeData {
    ThemeData themeData;
    switch (mode) {
      case CustomThemeMode.system:
        themeData = ui.window.platformBrightness == Brightness.light
            ? lightTheme
            : darkTheme;
        break;
      case CustomThemeMode.light:
        themeData = lightTheme;
        break;
      case CustomThemeMode.dart:
        themeData = darkTheme;
        break;
    }
    return themeData;
  }

  /// 默认主题数据
  ThemeData get defaultThemeData => lightTheme;
}
