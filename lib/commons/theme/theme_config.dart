// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

import 'package:weclubbing/commons/theme/theme_base.dart';
import 'package:weclubbing/commons/theme/theme_colors.dart';
import 'package:weclubbing/commons/theme/theme_components.dart';
import 'package:weclubbing/commons/theme/theme_text_styles.dart';

export 'package:weclubbing/commons/theme/theme_base.dart';
export 'package:weclubbing/commons/theme/theme_colors.dart';
export 'package:weclubbing/commons/theme/theme_components.dart';
export 'package:weclubbing/commons/theme/theme_text_styles.dart';

/// 设计规范
class ThemeConfig {
  /// 基础颜色
  final ThemeColors colors;

  /// 基础规范
  final ThemeBase base;

  // 组件规范
  final ThemeTextStyles textStyles;

  // 组件规范
  final ThemeComponents components;

  /// 初始化
  ThemeConfig({
    @required this.colors,
    @required this.base,
    @required this.textStyles,
    @required this.components,
  });
}
