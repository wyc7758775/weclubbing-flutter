import 'package:flutter/material.dart';

/// 设计规范-组件规范-密码输入框规范
class DSPasswordInputTheme {
  /// 构造
  DSPasswordInputTheme({
    required this.passwordInputHeight,
    required this.passwordInputGutter,
    required this.passwordInputFontSize,
    required this.passwordInputFontColor,
    // required this.passwordInputLineHeight,
    required this.passwordInputBorderWidth,
    required this.passwordInputBorderColor,
    required this.passwordInputBorderRadius,
    required this.passwordInputBackgroundColor,
    required this.passwordInputCursorColor,
    required this.passwordInputCursorWidth,
    required this.passwordInputCursorHeight,
    required this.passwordInputCursorFadeInDuration,
    required this.passwordInputCursorFadeOutDuration,
    required this.passwordInputCursorFadeWaitForStarDuration,
  });

  /// 高度
  final double passwordInputHeight;

  /// 间距
  final double passwordInputGutter;

  /// 文本大小
  final double passwordInputFontSize;

  /// 文本颜色
  final Color passwordInputFontColor;

  /// 文本行高
  // final double passwordInputLineHeight;

  /// 边框宽度
  final double passwordInputBorderWidth;

  /// 边框颜色
  final Color passwordInputBorderColor;

  /// 圆角
  final double passwordInputBorderRadius;

  /// 背景颜色
  final Color passwordInputBackgroundColor;

  /// 光标颜色
  final Color passwordInputCursorColor;

  /// 光标宽度
  final double passwordInputCursorWidth;

  /// 光标高度
  final double passwordInputCursorHeight;

  /// 光标渐入动画时间
  final int passwordInputCursorFadeInDuration;

  /// 光标渐出动画时间
  final int passwordInputCursorFadeOutDuration;

  /// 光标渐入渐出等待时间
  final int passwordInputCursorFadeWaitForStarDuration;

  /// 复制
  DSPasswordInputTheme copyWith({
    double? passwordInputHeight,
    double? passwordInputGutter,
    double? passwordInputFontSize,
    Color? passwordInputFontColor,
    // double? passwordInputLineHeight,
    double? passwordInputBorderWidth,
    Color? passwordInputBorderColor,
    double? passwordInputBorderRadius,
    Color? passwordInputBackgroundColor,
    Color? passwordInputCursorColor,
    double? passwordInputCursorWidth,
    double? passwordInputCursorHeight,
    int? passwordInputCursorFadeInDuration,
    int? passwordInputCursorFadeOutDuration,
    int? passwordInputCursorFadeWaitForStarDuration,
  }) {
    return DSPasswordInputTheme(
      passwordInputHeight: passwordInputHeight ?? this.passwordInputHeight,
      passwordInputGutter: passwordInputGutter ?? this.passwordInputGutter,
      passwordInputFontSize:
          passwordInputFontSize ?? this.passwordInputFontSize,
      passwordInputFontColor:
          passwordInputFontColor ?? this.passwordInputFontColor,
      // passwordInputLineHeight: passwordInputLineHeight ?? this.passwordInputLineHeight,
      passwordInputBorderWidth:
          passwordInputBorderWidth ?? this.passwordInputBorderWidth,
      passwordInputBorderColor:
          passwordInputBorderColor ?? this.passwordInputBorderColor,
      passwordInputBorderRadius:
          passwordInputBorderRadius ?? this.passwordInputBorderRadius,
      passwordInputBackgroundColor:
          passwordInputBackgroundColor ?? this.passwordInputBackgroundColor,
      passwordInputCursorColor:
          passwordInputCursorColor ?? this.passwordInputCursorColor,
      passwordInputCursorWidth:
          passwordInputCursorWidth ?? this.passwordInputCursorWidth,
      passwordInputCursorHeight:
          passwordInputCursorHeight ?? this.passwordInputCursorHeight,
      passwordInputCursorFadeInDuration: passwordInputCursorFadeInDuration ??
          this.passwordInputCursorFadeInDuration,
      passwordInputCursorFadeOutDuration: passwordInputCursorFadeOutDuration ??
          this.passwordInputCursorFadeOutDuration,
      passwordInputCursorFadeWaitForStarDuration:
          passwordInputCursorFadeWaitForStarDuration ??
              this.passwordInputCursorFadeWaitForStarDuration,
    );
  }

  /// 合并
  DSPasswordInputTheme merge(DSPasswordInputTheme? other) {
    return copyWith(
      passwordInputHeight: other?.passwordInputHeight,
      passwordInputGutter: other?.passwordInputGutter,
      passwordInputFontSize: other?.passwordInputFontSize,
      passwordInputFontColor: other?.passwordInputFontColor,
      // passwordInputLineHeight: other?.passwordInputLineHeight,
      passwordInputBorderWidth: other?.passwordInputBorderWidth,
      passwordInputBorderColor: other?.passwordInputBorderColor,
      passwordInputBorderRadius: other?.passwordInputBorderRadius,
      passwordInputBackgroundColor: other?.passwordInputBackgroundColor,
      passwordInputCursorColor: other?.passwordInputCursorColor,
      passwordInputCursorWidth: other?.passwordInputCursorWidth,
      passwordInputCursorHeight: other?.passwordInputCursorHeight,
      passwordInputCursorFadeInDuration:
          other?.passwordInputCursorFadeInDuration,
      passwordInputCursorFadeOutDuration:
          other?.passwordInputCursorFadeOutDuration,
      passwordInputCursorFadeWaitForStarDuration:
          other?.passwordInputCursorFadeWaitForStarDuration,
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
        "passwordInputHeight": passwordInputHeight,
        "passwordInputGutter": passwordInputGutter,
        "passwordInputFontSize": passwordInputFontSize,
        "passwordInputFontColor": passwordInputFontColor,
        // "passwordInputLineHeight": passwordInputLineHeight,
        "passwordInputBorderWidth": passwordInputBorderWidth,
        "passwordInputBorderColor": passwordInputBorderColor,
        "passwordInputBorderRadius": passwordInputBorderRadius,
        "passwordInputBackgroundColor": passwordInputBackgroundColor,
        "passwordInputCursorColor": passwordInputCursorColor,
        "passwordInputCursorWidth": passwordInputCursorWidth,
        "passwordInputCursorHeight": passwordInputCursorHeight,
        "passwordInputCursorFadeInDuration": passwordInputCursorFadeInDuration,
        "passwordInputCursorFadeOutDuration":
            passwordInputCursorFadeOutDuration,
        "passwordInputCursorFadeWaitForStarDuration":
            passwordInputCursorFadeWaitForStarDuration,
      };
}
