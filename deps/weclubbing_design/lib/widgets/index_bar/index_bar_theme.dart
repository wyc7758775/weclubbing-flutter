import 'package:flutter/material.dart';

/// 设计规范-组件规范-搜索规范
class DSIndexBarTheme {
  /// 构造
  DSIndexBarTheme({
    this.padding,
    this.headColor,
    this.childColor,
    this.headSize,
    this.headTextColor,
    this.childSize,
    this.childTextColor,
    this.dividerColor,
    this.headHeight,
    this.childHeight,
    this.tagCheckColor,
    this.tagColor,
  });

  /// 内边距
  final double? padding;

  /// 头背景颜色
  final Color? headColor;

  /// 子背景颜色
  final Color? childColor;

  /// 头文字样式
  final double? headSize;

  /// 头文字颜色
  final Color? headTextColor;

  /// 子文字样式
  final double? childSize;

  /// 子文字颜色
  final Color? childTextColor;

  /// 分割线颜色
  final Color? dividerColor;

  /// 头高度
  final double? headHeight;

  /// 子高度
  final double? childHeight;

  /// tag选中颜色
  final Color? tagCheckColor;

  /// tag未选颜色
  final Color? tagColor;

  /// 复制
DSIndexBarTheme copyWith({
    double? padding,
  Color? headColor,
  Color? childColor,
  double? headSize,
  Color? headTextColor,
  double? childSize,
  Color? childTextColor,
  Color? dividerColor,
  double? headHeight,
  double? childHeight,
  Color? tagCheckColor,
  Color? tagColor,
  }) {
    return DSIndexBarTheme(
      padding: padding ?? this.padding,
      headColor: headColor ?? this.headColor,
      childColor: childColor ?? this.childColor,
      headSize:  headSize ?? this.headSize,
      headTextColor: headTextColor ?? this.headTextColor,
      childSize: childSize ?? this.childSize,
      childTextColor: childTextColor ?? this.childTextColor,
      dividerColor: dividerColor ?? this.dividerColor,
      headHeight: headHeight ?? this.headHeight,
      childHeight: childHeight ?? this.headHeight,
      tagCheckColor: tagCheckColor ?? this.tagCheckColor,
      tagColor: tagColor ?? this.tagColor,
    );
  }

  /// 合并
DSIndexBarTheme merge(DSIndexBarTheme? other) {
    return copyWith(
      padding: other?.padding,
      headColor: other?.headColor,
      childColor: other?.childColor,
      headSize:  other?.headSize,
      headTextColor: other?.headTextColor,
      childSize: other?.childSize,
      childTextColor: other?.childTextColor,
      dividerColor: other?.dividerColor,
      headHeight: other?.headHeight,
      childHeight: other?.childHeight,
      tagCheckColor: other?.tagCheckColor,
      tagColor: other?.tagColor,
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
    "padding": padding,
    "headColor": headColor,
    "childColor": childColor,
    "headSize": headSize,
    "headTextColor": headTextColor,
    "childSize": childSize,
    "childTextColor": childTextColor,
    "dividerColor": dividerColor,
    "headHeight": headHeight,
    "childHeight": childHeight,
    "tagCheckColor": tagCheckColor,
    "tagColor": tagColor,
  };
}
