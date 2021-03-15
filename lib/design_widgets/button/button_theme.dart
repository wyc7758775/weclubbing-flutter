import 'package:flutter/material.dart';

/// 设计规范-组件规范-按钮规范
class DSButtonTheme {
  /// 构造
  DSButtonTheme({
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
  });

  /// 超小按钮高度
  final double buttonMiniSizeHeight;

  /// 超小按钮字体大小
  final double buttonMiniSizeFontSize;

  /// 小按钮高度
  final double buttonSmallSizeHeight;

  /// 小按钮字体大小
  final double buttonSmallSizeFontSize;

  /// 重按钮高度
  final double buttonNormalSizeHeight;

  /// 重按钮字体大小
  final double buttonNormalSizeFontSize;

  /// 大按钮高度
  final double buttonLargeSizeHeight;

  /// 大按钮字体大小
  final double buttonLargeSizeFontSize;

  /// 默认按钮高度
  final double buttonNormalTypeHeight;

  /// 默认按钮字体行高
  final double buttonNormalTypeLineHeight;

  /// 默认按钮字体大小
  final double buttonNormalTypeFontSize;

  /// 默认按钮字体颜色
  final Color buttonNormalTypeColor;

  /// 默认按钮背景颜色
  final Color buttonNormalTypeBackgroundColor;

  /// 默认按钮边框颜色
  final Color buttonNormalTypeBorderColor;

  /// 主要按钮字体颜色
  final Color buttonPrimaryTypeColor;

  /// 主要按钮背景颜色
  final Color buttonPrimaryTypeBackgroundColor;

  /// 主要按钮边框颜色
  final Color buttonPrimaryTypeBorderColor;

  /// 成功按钮字体颜色
  final Color buttonSuccessTypeColor;

  /// 成功按钮背景颜色
  final Color buttonSuccessTypeBackgroundColor;

  /// 成功按钮边框颜色
  final Color buttonSuccessTypeBorderColor;

  /// 危险按钮字体颜色
  final Color buttonDangerTypeColor;

  /// 危险按钮背景颜色
  final Color buttonDangerTypeBackgroundColor;

  /// 危险按钮边框颜色
  final Color buttonDangerTypeBorderColor;

  /// 警告按钮字体颜色
  final Color buttonWarningTypeColor;

  /// 警告按钮背景颜色
  final Color buttonWarningTypeBackgroundColor;

  /// 警告按钮边框颜色
  final Color buttonWarningTypeBorderColor;

  /// 按钮边框宽度
  final double buttonBorderWidth;

  /// 按钮圆角大小
  final double buttonBorderRadius;

  /// 圆形按钮圆角大小
  final double buttonRoundBorderRadius;

  /// 朴素按钮背景颜色
  final Color buttonPlainBackgroundColor;

  /// 禁用按钮透明度
  final double buttonDisabledOpacity;

  /// 复制
  DSButtonTheme copyWith({
    double? buttonMiniSizeHeight,
    double? buttonMiniSizeFontSize,
    double? buttonSmallSizeHeight,
    double? buttonSmallSizeFontSize,
    double? buttonNormalSizeHeight,
    double? buttonNormalSizeFontSize,
    double? buttonLargeSizeHeight,
    double? buttonLargeSizeFontSize,
    double? buttonNormalTypeHeight,
    double? buttonNormalTypeLineHeight,
    double? buttonNormalTypeFontSize,
    Color? buttonNormalTypeColor,
    Color? buttonNormalTypeBackgroundColor,
    Color? buttonNormalTypeBorderColor,
    Color? buttonPrimaryTypeColor,
    Color? buttonPrimaryTypeBackgroundColor,
    Color? buttonPrimaryTypeBorderColor,
    Color? buttonSuccessTypeColor,
    Color? buttonSuccessTypeBackgroundColor,
    Color? buttonSuccessTypeBorderColor,
    Color? buttonDangerTypeColor,
    Color? buttonDangerTypeBackgroundColor,
    Color? buttonDangerTypeBorderColor,
    Color? buttonWarningTypeColor,
    Color? buttonWarningTypeBackgroundColor,
    Color? buttonWarningTypeBorderColor,
    double? buttonBorderWidth,
    double? buttonBorderRadius,
    double? buttonRoundBorderRadius,
    Color? buttonPlainBackgroundColor,
    double? buttonDisabledOpacity,
  }) {
    return DSButtonTheme(
      buttonMiniSizeHeight: buttonMiniSizeHeight ?? this.buttonMiniSizeHeight,
      buttonMiniSizeFontSize:
          buttonMiniSizeFontSize ?? this.buttonMiniSizeFontSize,
      buttonSmallSizeHeight:
          buttonSmallSizeHeight ?? this.buttonSmallSizeHeight,
      buttonSmallSizeFontSize:
          buttonSmallSizeFontSize ?? this.buttonSmallSizeFontSize,
      buttonNormalSizeHeight:
          buttonNormalSizeHeight ?? this.buttonNormalSizeHeight,
      buttonNormalSizeFontSize:
          buttonNormalSizeFontSize ?? this.buttonNormalSizeFontSize,
      buttonLargeSizeHeight:
          buttonLargeSizeHeight ?? this.buttonLargeSizeHeight,
      buttonLargeSizeFontSize:
          buttonLargeSizeFontSize ?? this.buttonLargeSizeFontSize,
      buttonNormalTypeHeight:
          buttonNormalTypeHeight ?? this.buttonNormalTypeHeight,
      buttonNormalTypeLineHeight:
          buttonNormalTypeLineHeight ?? this.buttonNormalTypeLineHeight,
      buttonNormalTypeFontSize:
          buttonNormalTypeFontSize ?? this.buttonNormalTypeFontSize,
      buttonNormalTypeColor:
          buttonNormalTypeColor ?? this.buttonNormalTypeColor,
      buttonNormalTypeBackgroundColor: buttonNormalTypeBackgroundColor ??
          this.buttonNormalTypeBackgroundColor,
      buttonNormalTypeBorderColor:
          buttonNormalTypeBorderColor ?? this.buttonNormalTypeBorderColor,
      buttonPrimaryTypeColor:
          buttonPrimaryTypeColor ?? this.buttonPrimaryTypeColor,
      buttonPrimaryTypeBackgroundColor: buttonPrimaryTypeBackgroundColor ??
          this.buttonPrimaryTypeBackgroundColor,
      buttonPrimaryTypeBorderColor:
          buttonPrimaryTypeBorderColor ?? this.buttonPrimaryTypeBorderColor,
      buttonSuccessTypeColor:
          buttonSuccessTypeColor ?? this.buttonSuccessTypeColor,
      buttonSuccessTypeBackgroundColor: buttonSuccessTypeBackgroundColor ??
          this.buttonSuccessTypeBackgroundColor,
      buttonSuccessTypeBorderColor:
          buttonSuccessTypeBorderColor ?? this.buttonSuccessTypeBorderColor,
      buttonDangerTypeColor:
          buttonDangerTypeColor ?? this.buttonDangerTypeColor,
      buttonDangerTypeBackgroundColor: buttonDangerTypeBackgroundColor ??
          this.buttonDangerTypeBackgroundColor,
      buttonDangerTypeBorderColor:
          buttonDangerTypeBorderColor ?? this.buttonDangerTypeBorderColor,
      buttonWarningTypeColor:
          buttonWarningTypeColor ?? this.buttonWarningTypeColor,
      buttonWarningTypeBackgroundColor: buttonWarningTypeBackgroundColor ??
          this.buttonWarningTypeBackgroundColor,
      buttonWarningTypeBorderColor:
          buttonWarningTypeBorderColor ?? this.buttonWarningTypeBorderColor,
      buttonBorderWidth: buttonBorderWidth ?? this.buttonBorderWidth,
      buttonBorderRadius: buttonBorderRadius ?? this.buttonBorderRadius,
      buttonRoundBorderRadius:
          buttonRoundBorderRadius ?? this.buttonRoundBorderRadius,
      buttonPlainBackgroundColor:
          buttonPlainBackgroundColor ?? this.buttonPlainBackgroundColor,
      buttonDisabledOpacity:
          buttonDisabledOpacity ?? this.buttonDisabledOpacity,
    );
  }

  /// 合并
  DSButtonTheme merge(DSButtonTheme? other) {
    return copyWith(
      buttonMiniSizeHeight: other?.buttonMiniSizeHeight,
      buttonMiniSizeFontSize: other?.buttonMiniSizeFontSize,
      buttonSmallSizeHeight: other?.buttonSmallSizeHeight,
      buttonSmallSizeFontSize: other?.buttonSmallSizeFontSize,
      buttonNormalSizeHeight: other?.buttonNormalSizeHeight,
      buttonNormalSizeFontSize: other?.buttonNormalSizeFontSize,
      buttonLargeSizeHeight: other?.buttonLargeSizeHeight,
      buttonLargeSizeFontSize: other?.buttonLargeSizeFontSize,
      buttonNormalTypeHeight: other?.buttonNormalTypeHeight,
      buttonNormalTypeLineHeight: other?.buttonNormalTypeLineHeight,
      buttonNormalTypeFontSize: other?.buttonNormalTypeFontSize,
      buttonNormalTypeColor: other?.buttonNormalTypeColor,
      buttonNormalTypeBackgroundColor: other?.buttonNormalTypeBackgroundColor,
      buttonNormalTypeBorderColor: other?.buttonNormalTypeBorderColor,
      buttonPrimaryTypeColor: other?.buttonPrimaryTypeColor,
      buttonPrimaryTypeBackgroundColor: other?.buttonPrimaryTypeBackgroundColor,
      buttonPrimaryTypeBorderColor: other?.buttonPrimaryTypeBorderColor,
      buttonSuccessTypeColor: other?.buttonSuccessTypeColor,
      buttonSuccessTypeBackgroundColor: other?.buttonSuccessTypeBackgroundColor,
      buttonSuccessTypeBorderColor: other?.buttonSuccessTypeBorderColor,
      buttonDangerTypeColor: other?.buttonDangerTypeColor,
      buttonDangerTypeBackgroundColor: other?.buttonDangerTypeBackgroundColor,
      buttonDangerTypeBorderColor: other?.buttonDangerTypeBorderColor,
      buttonWarningTypeColor: other?.buttonWarningTypeColor,
      buttonWarningTypeBackgroundColor: other?.buttonWarningTypeBackgroundColor,
      buttonWarningTypeBorderColor: other?.buttonWarningTypeBorderColor,
      buttonBorderWidth: other?.buttonBorderWidth,
      buttonBorderRadius: other?.buttonBorderRadius,
      buttonRoundBorderRadius: other?.buttonRoundBorderRadius,
      buttonPlainBackgroundColor: other?.buttonPlainBackgroundColor,
      buttonDisabledOpacity: other?.buttonDisabledOpacity,
    );
  }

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
      };
}
