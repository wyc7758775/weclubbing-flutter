import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/diagnostics.dart';
import 'package:weclubbing_design/theme/theme_2.dart';

/// 设计规范-组件规范-搜索规范
class DSSearchThemeData with Diagnosticable {
  /// 构造
  DSSearchThemeData({
    this.padding,
    this.color,
    this.backgroundColor,
    this.height,
    this.labelPadding,
    this.labelColor,
    this.labelSize,
    this.iconColor,
    this.iconSize,
    this.clearSize,
    this.clearColor,
    this.clearPadding,
    this.iconPadding,
    this.aheadPadding,
    this.actionPadding,
    this.textColor,
    this.textSize,
    this.hintColor,
    this.hintSize,
  });

  /// 内边距
  final double? padding;

  /// 背景颜色
  final Color? color;

  /// 内容背景颜色
  final Color? backgroundColor;

  /// 输入框高度
  final double? height;

  /// 左侧文本内边距
  final double? labelPadding;

  /// 左侧文本字体颜色
  final Color? labelColor;

  /// 左侧文本字体大小
  final double? labelSize;

  /// 左侧图标颜色
  final Color? iconColor;

  /// 左侧图标大小
  final double? iconSize;

  /// 左侧图标右边距
  final double? iconPadding;

  /// 清除按钮大小
  final double? clearSize;

  /// 清除按钮颜色
  final Color? clearColor;

  /// 清除按钮左边距
  final double? clearPadding;

  /// 操作按钮左边距
  final double? actionPadding;

  /// 左侧组件右边距
  final double? aheadPadding;

  /// 输入框文字大小
  final double? textSize;

  /// 输入框文字颜色
  final Color? textColor;

  /// 提示文字大小
  final double? hintSize;

  /// 提示文字颜色
  final Color? hintColor;

  /// 复制
  DSSearchThemeData copyWith({
    double? padding,
    Color? color,
    Color? backgroundColor,
    double? height,
    double? labelPadding,
    Color? labelColor,
    double? labelSize,
    Color? iconColor,
    double? iconSize,
    double? clearSize,
    Color? clearColor,
    double? iconPadding,
    double? clearPadding,
    double? aheadPadding,
    double? actionPadding,
    double? textSize,
    Color? textColor,
    double? hintSize,
    Color? hintColor,
  }) {
    return DSSearchThemeData(
      padding: padding ?? this.padding,
      color: color ?? this.color,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      height: height ?? this.height,
      labelPadding: labelPadding ?? this.labelPadding,
      labelColor: labelColor ?? this.labelColor,
      labelSize: labelSize ?? this.labelSize,
      iconColor: iconColor ?? this.iconColor,
      iconSize: iconSize ?? this.iconSize,
      clearSize: clearSize ?? this.clearSize,
      clearColor: clearColor ?? this.clearColor,
      iconPadding: iconPadding ?? this.iconPadding,
      clearPadding: clearPadding ?? this.clearPadding,
      aheadPadding: aheadPadding ?? this.aheadPadding,
      actionPadding: actionPadding ?? this.actionPadding,
      textSize: textSize ?? this.textSize,
      textColor: textColor ?? this.textColor,
      hintColor: hintColor ?? this.hintColor,
      hintSize: hintSize ?? this.hintSize,
    );
  }

  /// 合并
  DSSearchThemeData merge(DSSearchThemeData? other) {
    return copyWith(
      padding: other?.padding,
      color: other?.color,
      backgroundColor: other?.backgroundColor,
      height: other?.height,
      labelPadding: other?.labelPadding,
      labelColor: other?.labelColor,
      labelSize: other?.labelSize,
      iconColor: other?.iconColor,
      iconSize: other?.iconSize,
      clearSize: other?.clearSize,
      clearColor: other?.clearColor,
      iconPadding: other?.iconPadding,
      clearPadding: other?.clearPadding,
      aheadPadding: other?.aheadPadding,
      actionPadding: other?.actionPadding,
      textSize: other?.textSize,
      textColor: other?.textColor,
      hintColor: other?.hintColor,
      hintSize: other?.hintSize,
    );
  }

  /// 亮色
  const DSSearchThemeData.light({
    this.padding = 12.0,
    this.color = Colors.white,
    this.backgroundColor = const Color(0xffF8F8F8),
    this.height = 44.0,
    this.labelPadding = 17.0,
    this.labelColor = Colors.black,
    this.labelSize = 16.0,
    this.iconColor = Colors.black,
    this.iconSize = 24.0,
    this.clearSize = 24.0,
    this.clearColor = Colors.black,
    this.clearPadding = 8.0,
    this.iconPadding = 8.0,
    this.aheadPadding = 16.0,
    this.actionPadding = 17.0,
    this.textColor = Colors.black,
    this.textSize = 12.0,
    this.hintSize = 12.0,
    this.hintColor = const Color(0xffABB1B8),
  });

  /// 暗色
  const DSSearchThemeData.dark({
    this.padding = 12.0,
    this.color = Colors.white,
    this.backgroundColor = const Color(0xffF8F8F8),
    this.height = 44.0,
    this.labelPadding = 17.0,
    this.labelColor = Colors.black,
    this.labelSize = 16.0,
    this.iconColor = Colors.black,
    this.iconSize = 24.0,
    this.clearSize = 24.0,
    this.clearColor = Colors.black,
    this.clearPadding = 8.0,
    this.iconPadding = 8.0,
    this.aheadPadding = 16.0,
    this.actionPadding = 17.0,
    this.textColor = Colors.black,
    this.textSize = 12.0,
    this.hintSize = 12.0,
    this.hintColor = const Color(0xffABB1B8),
  });

  /// 线性插值
  static DSSearchThemeData lerp(
      DSSearchThemeData? a, DSSearchThemeData? b, double t) {
    return DSSearchThemeData(
      padding: lerpDouble(a?.padding, b?.padding, t),
      color: Color.lerp(a?.color, b?.color, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      height: lerpDouble(a?.height, b?.height, t),
      labelSize: lerpDouble(a?.labelSize, b?.labelSize, t),
      labelColor: Color.lerp(a?.labelColor, b?.labelColor, t),
      labelPadding: lerpDouble(a?.labelPadding, b?.labelPadding, t),
      iconColor: Color.lerp(a?.iconColor, b?.iconColor, t),
      iconSize: lerpDouble(a?.iconSize, b?.iconSize, t),
      clearColor: Color.lerp(a?.clearColor, b?.clearColor, t),
      clearSize: lerpDouble(a?.clearSize, b?.clearSize, t),
      clearPadding: lerpDouble(a?.clearPadding, b?.clearPadding, t),
      aheadPadding: lerpDouble(a?.aheadPadding, b?.aheadPadding, t),
      iconPadding: lerpDouble(a?.iconPadding, b?.iconPadding, t),
      actionPadding: lerpDouble(a?.actionPadding, b?.actionPadding, t),
      textColor: Color.lerp(a?.textColor, b?.textColor, t),
      textSize: lerpDouble(a?.textSize, b?.textSize, t),
      hintColor: Color.lerp(a?.hintColor, b?.hintColor, t),
      hintSize: lerpDouble(a?.hintSize, b?.hintSize, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      padding,
      color,
      backgroundColor,
      height,
      labelSize,
      labelColor,
      labelPadding,
      iconColor,
      iconSize,
      clearColor,
      clearSize,
      clearPadding,
      aheadPadding,
      iconPadding,
      actionPadding,
      textColor,
      textSize,
      hintColor,
      hintSize,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSSearchThemeData &&
        other.padding == padding &&
        other.color == color &&
        other.backgroundColor == backgroundColor &&
        other.height == height &&
        other.labelSize == labelSize &&
        other.labelColor == labelColor &&
        other.labelPadding == labelPadding &&
        other.iconColor == iconColor &&
        other.iconSize == iconSize &&
        other.clearColor == clearColor &&
        other.clearSize == clearSize &&
        other.clearPadding == clearPadding &&
        other.aheadPadding == aheadPadding &&
        other.iconPadding == iconPadding &&
        other.actionPadding == actionPadding &&
        other.textColor == textColor &&
        other.textSize == textSize &&
        other.hintColor == hintColor &&
        other.hintSize == hintSize;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>(
        'padding', padding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'color', color,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('height', height,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('labelColor', labelColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('labelSize', labelSize,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('labelPadding', labelPadding, defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('iconColor', iconColor, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('iconSize', iconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('clearSize', clearSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('clearColor', clearColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('clearPadding', clearPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('aheadPadding', aheadPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('iconPadding', iconPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('actionPadding', actionPadding,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('textColor', textColor, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('textSize', textSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('hintColor', hintColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('hintSize', hintSize,
        defaultValue: null));
  }

}

/// 输入框主题
class DSSearchTheme extends InheritedTheme {
  /// 构造
  const DSSearchTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 主题数据
  final DSSearchThemeData data;

  /// 上下文主题数据
  static DSSearchThemeData of(BuildContext context) {
    final DSSearchTheme? fieldTheme =
    context.dependOnInheritedWidgetOfExactType<DSSearchTheme>();
    // return fieldTheme?.data ?? DSTheme.of(context).fieldThemeData;
    return DSTheme.of(context).searchThemeData.merge(fieldTheme?.data);
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSSearchTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSSearchTheme oldWidget) => data != oldWidget.data;
}
