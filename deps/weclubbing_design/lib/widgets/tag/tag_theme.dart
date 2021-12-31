import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/theme/theme.dart';

/// 设计规范-组件规范-标签规范
class DSTagThemeData with Diagnosticable {
  /// 构造
  DSTagThemeData({
    this.padding,
    this.titleStyle,
    this.borderColor,
    this.borderRadius,
    this.borderWidth,
    this.delColor,
    this.color,
    this.disableColor,
    this.minWidth,
    this.minHeight,
  });

  /// 内边距
  final EdgeInsets? padding;

  /// 标题样式
  final TextStyle? titleStyle;

  /// 圆角
  final double? borderRadius;

  /// 边框
  final double? borderWidth;

  /// 边框颜色
  final Color? borderColor;

  /// 删除按钮颜色
  final Color? delColor;

  /// 颜色
  final Color? color;

  /// 不可点击颜色
  final Color? disableColor;

  /// 最小宽度
  final double? minWidth;

  /// 最小高
  final double? minHeight;

  /// 复制
  DSTagThemeData copyWith({
    EdgeInsets? padding,
    TextStyle? titleStyle,
    double? borderRadius,
    double? borderWidth,
    Color? borderColor,
    Color? delColor,
    Color? color,
    Color? disableColor,
    double? minWidth,
    double? minHeight,
  }) {
    return DSTagThemeData(
      padding: padding ?? this.padding,
      titleStyle: titleStyle ?? this.titleStyle,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      borderColor: borderColor ?? this.borderColor,
      delColor: delColor ?? this.delColor,
      color: color ?? this.color,
      disableColor: disableColor ?? this.disableColor,
      minWidth: minWidth ?? this.minWidth,
      minHeight: minHeight ?? this.minHeight,
    );
  }

  /// 合并
  DSTagThemeData merge(DSTagThemeData? other) {
    return copyWith(
      padding: other?.padding,
      titleStyle: titleStyle!.merge(other?.titleStyle),
      borderRadius: other?.borderRadius,
      borderWidth: other?.borderWidth,
      borderColor: other?.borderColor,
      delColor: other?.delColor,
      color: other?.color,
      disableColor: other?.disableColor,
      minWidth: other?.minWidth,
      minHeight: other?.minHeight,
    );
  }

  /// 亮色
  const DSTagThemeData.light({
    this.padding = const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
    this.delColor = Colors.black,
    this.borderWidth = 0.0,
    this.borderRadius = 40,
    this.borderColor = const Color(0xffF8F8F8),
    this.titleStyle = const TextStyle(
        fontSize: 14, color: Color(0xff858C96), fontWeight: FontWeight.normal),
    this.color = Colors.white,
    this.disableColor = const Color(0xffF8F8F8),
    this.minWidth = 50,
    this.minHeight = 25,
  });

  /// 暗色
  const DSTagThemeData.dark({
    this.padding = const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
    this.delColor = Colors.black,
    this.borderWidth = 0.0,
    this.borderRadius = 40,
    this.borderColor = const Color(0xffF8F8F8),
    this.titleStyle = const TextStyle(
        fontSize: 14, color: Colors.black, fontWeight: FontWeight.normal),
    this.color = Colors.white,
    this.disableColor = const Color(0xffF8F8F8),
    this.minWidth = 50,
    this.minHeight = 25,
  });

  /// 线性插值
  static DSTagThemeData lerp(DSTagThemeData? a, DSTagThemeData? b, double t) {
    return DSTagThemeData(
      padding: EdgeInsets.lerp(a?.padding, b?.padding, t),
      delColor: Color.lerp(a?.delColor, b?.delColor, t),
      color: Color.lerp(a?.color, b?.color, t),
      borderWidth: lerpDouble(a?.borderWidth, b?.borderWidth, t),
      borderColor: Color.lerp(a?.borderColor, b?.borderColor, t),
      borderRadius: lerpDouble(a?.borderRadius, b?.borderRadius, t),
      titleStyle: TextStyle.lerp(a?.titleStyle, b?.titleStyle, t),
      disableColor: Color.lerp(a?.disableColor, b?.disableColor, t),
      minWidth: lerpDouble(a?.minWidth, b?.minWidth, t),
      minHeight: lerpDouble(a?.minHeight, b?.minHeight, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      delColor,
      color,
      padding,
      borderWidth,
      borderColor,
      borderRadius,
      titleStyle,
      disableColor,
      minWidth,
      minHeight,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSTagThemeData &&
        other.padding == padding &&
        other.color == color &&
        other.delColor == delColor &&
        other.borderWidth == borderWidth &&
        other.borderColor == borderColor &&
        other.borderRadius == borderRadius &&
        other.titleStyle == titleStyle &&
        other.disableColor == disableColor &&
        other.minWidth == minWidth &&
        other.minHeight == minHeight;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<EdgeInsets>('padding', padding,
        defaultValue: null));
    properties
        .add(DiagnosticsProperty<Color>('color', color, defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('delColor', delColor, defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('borderColor', borderColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderRadius', borderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderWidth', borderWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>('titleStyle', titleStyle,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('disableColor', disableColor,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('minWidth', minWidth, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('minHeight', minHeight,
        defaultValue: null));
  }
}

/// 标签主题
class DSTagTheme extends InheritedTheme {
  /// 构造
  const DSTagTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 主题数据
  final DSTagThemeData data;

  /// 上下文主题数据
  static DSTagThemeData of(BuildContext context) {
    final DSTagTheme? fieldTheme =
        context.dependOnInheritedWidgetOfExactType<DSTagTheme>();
    // return fieldTheme?.data ?? DSTheme.of(context).fieldThemeData;
    return DSTheme.of(context).tagThemeData.merge(fieldTheme?.data);
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSTagTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSTagTheme oldWidget) => data != oldWidget.data;
}
