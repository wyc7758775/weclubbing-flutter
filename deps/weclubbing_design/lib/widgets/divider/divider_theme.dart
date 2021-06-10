import 'package:flutter/material.dart';

/// 设计规范-组件规范-分割线规范
class DSDividerTheme {
  /// 构造
  DSDividerTheme({
    required this.dividerHorizontalPadding,
    required this.dividerTextColor,
    required this.dividerFontSize,
    // required this.dividerLineHeight,
    required this.dividerBorderColor,
    required this.dividerContentPadding,
    required this.dividerContentLeftWidth,
    required this.dividerContentRightWidth,
  });

  /// 横向内边距
  double dividerHorizontalPadding;

  /// 字体颜色
  Color dividerTextColor;

  /// 字体大小
  double dividerFontSize;

  /// 字体行高
  // double dividerLineHeight;

  /// 边框颜色
  Color dividerBorderColor;

  /// 内容内边距
  double dividerContentPadding;

  /// 左侧内容宽度
  double dividerContentLeftWidth;

  /// 右侧内容宽度
  double dividerContentRightWidth;

  /// 复制
  DSDividerTheme copyWith({
    double? dividerHorizontalPadding,
    Color? dividerTextColor,
    double? dividerFontSize,
    // double? dividerLineHeight,
    Color? dividerBorderColor,
    double? dividerContentPadding,
    double? dividerContentLeftWidth,
    double? dividerContentRightWidth,
  }) {
    return DSDividerTheme(
      dividerHorizontalPadding:
          dividerHorizontalPadding ?? this.dividerHorizontalPadding,
      dividerTextColor: dividerTextColor ?? this.dividerTextColor,
      dividerFontSize: dividerFontSize ?? this.dividerFontSize,
      // dividerLineHeight: dividerLineHeight ?? this.dividerLineHeight,
      dividerBorderColor: dividerBorderColor ?? this.dividerBorderColor,
      dividerContentPadding:
          dividerContentPadding ?? this.dividerContentPadding,
      dividerContentLeftWidth:
          dividerContentLeftWidth ?? this.dividerContentLeftWidth,
      dividerContentRightWidth:
          dividerContentRightWidth ?? this.dividerContentRightWidth,
    );
  }

  /// 合并
  DSDividerTheme merge(DSDividerTheme? other) {
    return copyWith(
      dividerHorizontalPadding: other?.dividerHorizontalPadding,
      dividerTextColor: other?.dividerTextColor,
      dividerFontSize: other?.dividerFontSize,
      // dividerLineHeight: other?.dividerLineHeight,
      dividerBorderColor: other?.dividerBorderColor,
      dividerContentPadding: other?.dividerContentPadding,
      dividerContentLeftWidth: other?.dividerContentLeftWidth,
      dividerContentRightWidth: other?.dividerContentRightWidth,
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
        "dividerHorizontalPadding": dividerHorizontalPadding,
        "dividerTextColor": dividerTextColor,
        "dividerFontSize": dividerFontSize,
        // "dividerLineHeight": dividerLineHeight,
        "dividerBorderColor": dividerBorderColor,
        "dividerContentPadding": dividerContentPadding,
        "dividerContentLeftWidth": dividerContentLeftWidth,
        "dividerContentRightWidth": dividerContentRightWidth,
      };
}
