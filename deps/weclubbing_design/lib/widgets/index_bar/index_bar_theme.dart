import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/theme/theme.dart';

/// 设计规范-组件规范-搜索规范
class DSIndexBarThemeData with Diagnosticable {
  /// 构造
  DSIndexBarThemeData({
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

  /// 亮色
  const DSIndexBarThemeData.light({
    this.padding = 20,
    this.headColor = const Color(0xffF8F8F8),
    this.childColor = Colors.white,
    this.headSize = 16.0,
    this.headTextColor = Colors.black,
    this.childSize = 14.0,
    this.childTextColor = Colors.black,
    this.dividerColor = const Color(0xffF8F8F8),
    this.headHeight = 50,
    this.childHeight = 60,
    this.tagColor = Colors.white,
    this.tagCheckColor = Colors.red,
  });

  /// 暗色
  const DSIndexBarThemeData.dark({
    this.padding = 20,
    this.headColor = const Color(0xffF8F8F8),
    this.childColor = Colors.white,
    this.headSize = 16.0,
    this.headTextColor = Colors.black,
    this.childSize = 14.0,
    this.childTextColor = Colors.black,
    this.dividerColor = const Color(0xffF8F8F8),
    this.headHeight = 50,
    this.childHeight = 60,
    this.tagColor = Colors.white,
    this.tagCheckColor = Colors.red,
  });

  /// 复制
  DSIndexBarThemeData copyWith({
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
    return DSIndexBarThemeData(
      padding: padding ?? this.padding,
      headColor: headColor ?? this.headColor,
      childColor: childColor ?? this.childColor,
      headSize: headSize ?? this.headSize,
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
  DSIndexBarThemeData merge(DSIndexBarThemeData? other) {
    return copyWith(
      padding: other?.padding,
      headColor: other?.headColor,
      childColor: other?.childColor,
      headSize: other?.headSize,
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

  /// 线性插值
  static DSIndexBarThemeData lerp(
      DSIndexBarThemeData? a, DSIndexBarThemeData? b, double t) {
    return DSIndexBarThemeData(
      padding: lerpDouble(a?.padding, b?.padding, t),
      headColor: Color.lerp(a?.headColor, b?.headColor, t),
      childColor: Color.lerp(a?.childColor, b?.childColor, t),
      headSize: lerpDouble(a?.headSize, b?.headSize, t),
      headTextColor: Color.lerp(a?.headTextColor, b?.headTextColor, t),
      childSize: lerpDouble(a?.childSize, b?.childSize, t),
      childTextColor: Color.lerp(a?.childTextColor, b?.childTextColor, t),
      headHeight: lerpDouble(a?.headHeight, b?.headHeight, t),
      dividerColor: Color.lerp(a?.dividerColor, b?.dividerColor, t),
      childHeight: lerpDouble(a?.childHeight, b?.childHeight, t),
      tagCheckColor: Color.lerp(a?.tagCheckColor, b?.tagCheckColor, t),
      tagColor: Color.lerp(a?.tagColor, b?.tagColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      padding,
      headColor,
      childColor,
      headSize,
      headTextColor,
      childSize,
      childTextColor,
      headHeight,
      dividerColor,
      childHeight,
      tagCheckColor,
      tagColor,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSIndexBarThemeData &&
        other.padding == padding &&
        other.headColor == headColor &&
        other.childColor == childColor &&
        other.headSize == headSize &&
        other.headTextColor == headTextColor &&
        other.childSize == childSize &&
        other.childTextColor == childTextColor &&
        other.headHeight == headHeight &&
        other.dividerColor == dividerColor &&
        other.childHeight == childHeight &&
        other.tagCheckColor == tagCheckColor &&
        other.tagColor == tagColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
        DiagnosticsProperty<double>('padding', padding, defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('headColor', headColor, defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('childColor', childColor,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('headSize', headSize, defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('headTextColor', headTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('childSize', childSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('childTextColor', childTextColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('headHeight', headHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('dividerColor', dividerColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('childHeight', childHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('tagCheckColor', tagCheckColor,
        defaultValue: null));
  }
}

/// 索引栏主题
class DSIndexBarTheme extends InheritedTheme {
  /// 构造
  const DSIndexBarTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 主题数据
  final DSIndexBarThemeData data;

  /// 上下文主题数据
  static DSIndexBarThemeData of(BuildContext context) {
    final DSIndexBarTheme? indexBarTheme =
        context.dependOnInheritedWidgetOfExactType<DSIndexBarTheme>();
    // return fieldTheme?.data ?? DSTheme.of(context).fieldThemeData;
    return DSTheme.of(context).indexBarThemeData.merge(indexBarTheme?.data);
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSIndexBarTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSIndexBarTheme oldWidget) => data != oldWidget.data;
}
