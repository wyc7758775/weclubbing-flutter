import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/diagnostics.dart';
import 'package:weclubbing_design/theme/theme_2.dart';

/// 设计规范-组件规范-搜索规范
class DSNoticeBarThemeData with Diagnosticable {
  /// 构造
  DSNoticeBarThemeData({
    this.padding,
    this.leadingIconColor,
    this.leadingIconSize,
    this.actionIconColor,
    this.actionIconSize,
    this.contentMargin,
    this.textStyle,
  });

  /// 内边距
  final EdgeInsets? padding;

  /// 左图标颜色
  final Color? leadingIconColor;

  /// 左侧图标大小
  final double? leadingIconSize;

  /// 右图标颜色
  final Color? actionIconColor;

  /// 右侧图标大小
  final double? actionIconSize;

  /// 文字外边距
  final EdgeInsets? contentMargin;

  /// 文字样式
  final TextStyle? textStyle;

  /// 复制
  DSNoticeBarThemeData copyWith({
    EdgeInsets? padding,
    Color? leadingIconColor,
    double? leadingIconSize,
    Color? actionIconColor,
    double? actionIconSize,
    EdgeInsets? contentMargin,
    TextStyle? textStyle,
  }) {
    return DSNoticeBarThemeData(
      padding: padding ?? this.padding,
      leadingIconColor: leadingIconColor ?? this.leadingIconColor,
      leadingIconSize: leadingIconSize ?? this.leadingIconSize,
      actionIconColor: actionIconColor ?? this.actionIconColor,
        actionIconSize: actionIconSize ?? this.actionIconSize,
        contentMargin : contentMargin ?? this.contentMargin,
        textStyle: textStyle ?? this.textStyle,
    );
  }

  /// 合并
  DSNoticeBarThemeData merge(DSNoticeBarThemeData? other) {
    return copyWith(
      padding: other?.padding,
      leadingIconColor: other?.leadingIconColor,
      leadingIconSize: other?.leadingIconSize,
      actionIconColor: other?.actionIconColor,
      actionIconSize: other?.actionIconSize,
      contentMargin: other?.contentMargin,
        textStyle : other?.textStyle,

    );
  }

  /// 亮色
  const DSNoticeBarThemeData.light({
    this.padding = const EdgeInsets.symmetric(horizontal: 12,),
    this.leadingIconColor = Colors.black,
    this.actionIconColor = Colors.black,
    this.leadingIconSize = 20,
    this.actionIconSize = 20,
    this.contentMargin = const EdgeInsets.symmetric(horizontal: 10),
    this.textStyle = const TextStyle(fontSize: 14,color: Colors.black),
  });

  /// 暗色
  const DSNoticeBarThemeData.dark({
    this.padding = const EdgeInsets.symmetric(horizontal: 12,),
    this.leadingIconColor = Colors.black,
    this.actionIconColor = Colors.black,
    this.leadingIconSize = 20,
    this.actionIconSize = 20,
    this.contentMargin = const EdgeInsets.symmetric(horizontal: 10),
    this.textStyle = const TextStyle(fontSize: 14,color: Colors.black),
  });

  /// 线性插值
  static DSNoticeBarThemeData lerp(
      DSNoticeBarThemeData? a, DSNoticeBarThemeData? b, double t) {
    return DSNoticeBarThemeData(
      padding: EdgeInsets.lerp(a?.padding, b?.padding, t),
      leadingIconColor: Color.lerp(a?.leadingIconColor, b?.leadingIconColor, t),
      actionIconColor: Color.lerp(a?.actionIconColor, b?.actionIconColor, t),
      leadingIconSize: lerpDouble(a?.leadingIconSize, b?.leadingIconSize, t),
      actionIconSize: lerpDouble(a?.actionIconSize, b?.actionIconSize, t),
      contentMargin: EdgeInsets.lerp(a?.contentMargin, b?.contentMargin, t),
      textStyle: TextStyle.lerp(a?.textStyle, b?.textStyle, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      padding,
      leadingIconColor,
      actionIconColor,
      leadingIconSize,
      actionIconSize,
      contentMargin,
      textStyle,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSNoticeBarThemeData &&
        other.padding == padding &&
        other.leadingIconColor == leadingIconColor &&
        other.actionIconColor == actionIconColor &&
        other.leadingIconSize == leadingIconSize &&
        other.actionIconSize == actionIconSize &&
        other.textStyle == textStyle &&
        other.contentMargin == contentMargin;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'padding', padding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<EdgeInsets>(
        'contentMargin', contentMargin,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('leadingIconColor', leadingIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('actionIconColor', actionIconColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('actionIconSize', actionIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('leadingIconSize', leadingIconSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<TextStyle>('textStyle', textStyle,
        defaultValue: null));
  }

}

/// 输入框主题
class DSNoticeBarTheme extends InheritedTheme {
  /// 构造
  const DSNoticeBarTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 主题数据
  final DSNoticeBarThemeData data;

  /// 上下文主题数据
  static DSNoticeBarThemeData of(BuildContext context) {
    final DSNoticeBarTheme? fieldTheme =
    context.dependOnInheritedWidgetOfExactType<DSNoticeBarTheme>();
    // return fieldTheme?.data ?? DSTheme.of(context).fieldThemeData;
    return DSTheme.of(context).noticeBarThemeData.merge(fieldTheme?.data);
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSNoticeBarTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSNoticeBarTheme oldWidget) => data != oldWidget.data;
}
