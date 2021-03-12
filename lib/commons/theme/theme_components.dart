// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

/// 设计规范-组件规范
class ThemeComponents {
  /// 图标
  final double iconSize12;
  final double iconSize16;
  final double iconSize20;
  final double iconSize24;
  final double iconSize32;
  final double iconSize40;
  final double iconSize44;

  /// 按钮
  // 按钮大小配置
  final double buttonMiniSizeHeight;
  final double buttonMiniSizeFontSize;
  final double buttonSmallSizeHeight;
  final double buttonSmallSizeFontSize;
  final double buttonNormalSizeHeight;
  final double buttonNormalSizeFontSize;
  final double buttonLargeSizeHeight;
  final double buttonLargeSizeFontSize;

  // 按钮类型配置
  final double buttonNormalTypeHeight;
  final double buttonNormalTypeLineHeight;
  final double buttonNormalTypeFontSize;
  final Color buttonNormalTypeColor;
  final Color buttonNormalTypeBackgroundColor;
  final Color buttonNormalTypeBorderColor;
  final Color buttonPrimaryTypeColor;
  final Color buttonPrimaryTypeBackgroundColor;
  final Color buttonPrimaryTypeBorderColor;
  final Color buttonSuccessTypeColor;
  final Color buttonSuccessTypeBackgroundColor;
  final Color buttonSuccessTypeBorderColor;
  final Color buttonDangerTypeColor;
  final Color buttonDangerTypeBackgroundColor;
  final Color buttonDangerTypeBorderColor;
  final Color buttonWarningTypeColor;
  final Color buttonWarningTypeBackgroundColor;
  final Color buttonWarningTypeBorderColor;

  // 按钮边框配置
  final double buttonBorderWidth;
  final double buttonBorderRadius;

  // 圆形按钮配置
  final double buttonRoundBorderRadius;

  // 朴素按钮配置
  final Color buttonPlainBackgroundColor;

  // 禁用按钮配置
  final double buttonDisabledOpacity;

  /// 单元格
  final double cellFontSize;
  final double cellLineHeight;
  final double cellVerticalPadding;
  final double cellHorizontalPadding;
  final Color cellTextColor;
  final Color cellBackgroundColor;
  final Color cellBorderColor;
  final Color cellActiveColor;
  final Color cellRequiredColor;
  final Color cellLabelColor;
  final double cellLabelFontSize;
  final double cellLabelLineHeight;
  final double cellLabelMarginBottom;
  final Color cellValueColor;
  final double cellIconSize;
  final Color cellRightIconColor;
  final double cellLargeVerticalPadding;
  final double cellLargeTitleFontSize;
  final double cellLargeLabelFontSize;

  /// 单元格组
  final Color cellGroupBackgroundColor;
  final Color cellGroupBorderColor;
  final Color cellGroupTitleColor;
  final double cellGroupTitleVerticalPadding;
  final double cellGroupTitleHorizontalPadding;
  final double cellGroupTitleFontSize;
  final double cellGroupTitleLineHeight;

  ThemeComponents({
    required this.iconSize12,
    required this.iconSize16,
    required this.iconSize20,
    required this.iconSize24,
    required this.iconSize32,
    required this.iconSize40,
    required this.iconSize44,
    required this.buttonMiniSizeHeight,
    required this.buttonMiniSizeFontSize,
    required this.buttonSmallSizeHeight,
    required this.buttonSmallSizeFontSize,
    required this.buttonNormalSizeFontSize,
    required this.buttonNormalSizeHeight,
    required this.buttonLargeSizeFontSize,
    required this.buttonLargeSizeHeight,
    required this.buttonNormalTypeHeight,
    required this.buttonNormalTypeLineHeight,
    required this.buttonNormalTypeFontSize,
    required this.buttonNormalTypeColor,
    required this.buttonNormalTypeBackgroundColor,
    required this.buttonNormalTypeBorderColor,
    required this.buttonPrimaryTypeColor,
    required this.buttonPrimaryTypeBackgroundColor,
    required this.buttonPrimaryTypeBorderColor,
    required this.buttonSuccessTypeColor,
    required this.buttonSuccessTypeBackgroundColor,
    required this.buttonSuccessTypeBorderColor,
    required this.buttonDangerTypeColor,
    required this.buttonDangerTypeBackgroundColor,
    required this.buttonDangerTypeBorderColor,
    required this.buttonWarningTypeColor,
    required this.buttonWarningTypeBackgroundColor,
    required this.buttonWarningTypeBorderColor,
    required this.buttonBorderWidth,
    required this.buttonBorderRadius,
    required this.buttonRoundBorderRadius,
    required this.buttonPlainBackgroundColor,
    required this.buttonDisabledOpacity,
    required this.cellFontSize,
    required this.cellLineHeight,
    required this.cellVerticalPadding,
    required this.cellHorizontalPadding,
    required this.cellTextColor,
    required this.cellBackgroundColor,
    required this.cellBorderColor,
    required this.cellActiveColor,
    required this.cellRequiredColor,
    required this.cellLabelColor,
    required this.cellLabelFontSize,
    required this.cellLabelLineHeight,
    required this.cellLabelMarginBottom,
    required this.cellValueColor,
    required this.cellIconSize,
    required this.cellRightIconColor,
    required this.cellLargeVerticalPadding,
    required this.cellLargeTitleFontSize,
    required this.cellLargeLabelFontSize,
    required this.cellGroupBackgroundColor,
    required this.cellGroupBorderColor,
    required this.cellGroupTitleColor,
    required this.cellGroupTitleVerticalPadding,
    required this.cellGroupTitleHorizontalPadding,
    required this.cellGroupTitleFontSize,
    required this.cellGroupTitleLineHeight,
  });

  /// 属性值
  T? keyValue<T>(String key) {
    final map = toMap();
    if (map.containsKey(key) && map[key] is T) {
      return map[key] as T;
    }
    return null;
  }

  /// 序列化
  Map<String, dynamic> toMap() => <String, dynamic>{
        "iconSize12": iconSize12,
        "iconSize16": iconSize16,
        "iconSize20": iconSize20,
        "iconSize24": iconSize24,
        "iconSize32": iconSize32,
        "iconSize40": iconSize40,
        "iconSize44": iconSize44,
        "buttonMiniSizeHeight": buttonMiniSizeHeight,
        "buttonMiniSizeFontSize": buttonMiniSizeFontSize,
        "buttonSmallSizeHeight": buttonSmallSizeHeight,
        "buttonSmallSizeFontSize": buttonSmallSizeFontSize,
        "buttonNormalSizeFontSize": buttonNormalSizeFontSize,
        "buttonNormalSizeHeight": buttonNormalSizeHeight,
        "buttonLargeSizeFontSize": buttonLargeSizeFontSize,
        "buttonLargeSizeHeight": buttonLargeSizeHeight,
        "buttonNormalTypeHeight": buttonNormalTypeHeight,
        "buttonNormalTypeLineHeight": buttonNormalTypeLineHeight,
        "buttonNormalTypeFontSize": buttonNormalTypeFontSize,
        "buttonNormalTypeColor": buttonNormalTypeColor,
        "buttonNormalTypeBackgroundColor": buttonNormalTypeBackgroundColor,
        "buttonNormalTypeBorderColor": buttonNormalTypeBorderColor,
        "buttonPrimaryTypeColor": buttonPrimaryTypeColor,
        "buttonPrimaryTypeBackgroundColor": buttonPrimaryTypeBackgroundColor,
        "buttonPrimaryTypeBorderColor": buttonPrimaryTypeBorderColor,
        "buttonSuccessTypeColor": buttonSuccessTypeColor,
        "buttonSuccessTypeBackgroundColor": buttonSuccessTypeBackgroundColor,
        "buttonSuccessTypeBorderColor": buttonSuccessTypeBorderColor,
        "buttonDangerTypeColor": buttonDangerTypeColor,
        "buttonDangerTypeBackgroundColor": buttonDangerTypeBackgroundColor,
        "buttonDangerTypeBorderColor": buttonDangerTypeBorderColor,
        "buttonWarningTypeColor": buttonWarningTypeColor,
        "buttonWarningTypeBackgroundColor": buttonWarningTypeBackgroundColor,
        "buttonWarningTypeBorderColor": buttonWarningTypeBorderColor,
        "buttonBorderWidth": buttonBorderWidth,
        "buttonBorderRadius": buttonBorderRadius,
        "buttonRoundBorderRadius": buttonRoundBorderRadius,
        "buttonPlainBackgroundColor": buttonPlainBackgroundColor,
        "buttonDisabledOpacity": buttonDisabledOpacity,
        "cellFontSize": cellFontSize,
        "cellLineHeight": cellLineHeight,
        "cellVerticalPadding": cellVerticalPadding,
        "cellHorizontalPadding": cellHorizontalPadding,
        "cellTextColor": cellTextColor,
        "cellBackgroundColor": cellBackgroundColor,
        "cellBorderColor": cellBorderColor,
        "cellActiveColor": cellActiveColor,
        "cellRequiredColor": cellRequiredColor,
        "cellLabelColor": cellLabelColor,
        "cellLabelFontSize": cellLabelFontSize,
        "cellLabelLineHeight": cellLabelLineHeight,
        "cellLabelMarginTop": cellLabelMarginBottom,
        "cellValueColor": cellValueColor,
        "cellIconSize": cellIconSize,
        "cellRightIconColor": cellRightIconColor,
        "cellLargeVerticalPadding": cellLargeVerticalPadding,
        "cellLargeTitleFontSize": cellLargeTitleFontSize,
        "cellLargeLabelFontSize": cellLargeLabelFontSize,
        "cellGroupBackgroundColor": cellGroupBackgroundColor,
        "cellGroupBorderColor": cellGroupBorderColor,
        "cellGroupTitleColor": cellGroupTitleColor,
        "cellGroupTitleVerticalPadding": cellGroupTitleVerticalPadding,
        "cellGroupTitleHorizontalPadding": cellGroupTitleHorizontalPadding,
        "cellGroupTitleFontSize": cellGroupTitleFontSize,
        "cellGroupTitleLineHeight": cellGroupTitleLineHeight,
      };
}
