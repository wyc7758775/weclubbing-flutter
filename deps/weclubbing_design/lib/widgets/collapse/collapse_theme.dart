import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/diagnostics.dart';
import 'package:weclubbing_design/theme/theme.dart';

/// 设计规范-组件规范-搜索规范
class DSCollapseThemeData with Diagnosticable {
  /// 构造
  DSCollapseThemeData({
    this.padding,
    this.headColor,
    this.iconColor,
    this.iconSize,
  });

  /// 内边距
  final EdgeInsets? padding;

  /// 背景颜色
  final Color? headColor;

  /// 右侧图标颜色
  final Color? iconColor;

  /// 左侧图标大小
  final double? iconSize;

  /// 复制
  DSCollapseThemeData copyWith({
    EdgeInsets? padding,
    EdgeInsets? contentPadding,
    Color? headColor,
    Color? contentColor,
    Color? iconColor,
    double? iconSize,
  }) {
    return DSCollapseThemeData(
      padding: padding ?? this.padding,
      headColor: headColor ?? this.headColor,
      iconColor: iconColor ?? this.iconColor,
      iconSize: iconSize ?? this.iconSize,
    );
  }

  /// 合并
  DSCollapseThemeData merge(DSCollapseThemeData? other) {
    return copyWith(
      padding: other?.padding,
      headColor: other?.headColor,
      iconColor: other?.iconColor,
      iconSize: other?.iconSize,
    );
  }

  /// 亮色
  const DSCollapseThemeData.light({
    this.padding = const EdgeInsets.symmetric(
      horizontal: 12,
    ),
    this.headColor = Colors.white,
    this.iconColor = Colors.black,
    this.iconSize = 20,
  });

  /// 暗色
  const DSCollapseThemeData.dark({
    this.padding = const EdgeInsets.symmetric(
      horizontal: 12,
    ),
    this.headColor = Colors.white,
    this.iconColor = Colors.black,
    this.iconSize = 20,
  });

  /// 线性插值
  static DSCollapseThemeData lerp(
      DSCollapseThemeData? a, DSCollapseThemeData? b, double t) {
    return DSCollapseThemeData(
      padding: EdgeInsets.lerp(a?.padding, b?.padding, t),
      headColor: Color.lerp(a?.headColor, b?.headColor, t),
      iconSize: lerpDouble(a?.iconSize, b?.iconSize, t),
      iconColor: Color.lerp(a?.iconColor, b?.iconColor, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      padding,
      headColor,
      iconSize,
      iconColor,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSCollapseThemeData &&
        other.padding == padding &&
        other.headColor == headColor &&
        other.iconColor == iconColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<EdgeInsets>('padding', padding,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('headColor', headColor, defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('iconColor', iconColor, defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('iconSize', iconSize, defaultValue: null));
  }
}

/// 输入框主题
class DSCollapseTheme extends InheritedTheme {
  /// 构造
  const DSCollapseTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 主题数据
  final DSCollapseThemeData data;

  /// 上下文主题数据
  static DSCollapseThemeData of(BuildContext context) {
    final DSCollapseTheme? fieldTheme =
        context.dependOnInheritedWidgetOfExactType<DSCollapseTheme>();
    // return fieldTheme?.data ?? DSTheme.of(context).fieldThemeData;
    return DSTheme.of(context).collapseThemeData.merge(fieldTheme?.data);
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSCollapseTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSCollapseTheme oldWidget) => data != oldWidget.data;
}
