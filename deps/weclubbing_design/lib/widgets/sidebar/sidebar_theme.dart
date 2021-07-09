import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 侧边导航主题数据
class DSSidebarThemeData with Diagnosticable {
  /// 字体大小
  final double? labelSize;

  /// 字体颜色
  final Color? labelColor;

  /// 右侧主体背景颜色
  final Color? activeBackgroundColor;

  /// 左侧列表背景颜色
  final Color? backgroundColor;

  /// 选中颜色
  final Color? activeColor;

  /// 禁用颜色
  final Color? disableColor;

  /// 指示器宽
  final double? indicatorWidth;

  /// 指示器高
  final double? indicatorHeight;

  /// 选项高
  final double? itemHeight;

  /// 选项高
  final double? listWidth;

  /// 构造
  const DSSidebarThemeData({
    this.labelColor,
    this.labelSize,
    this.activeBackgroundColor,
    this.backgroundColor,
    this.activeColor,
    this.disableColor,
    this.indicatorHeight,
    this.indicatorWidth,
    this.itemHeight,
    this.listWidth,
  });

  /// 亮色
  const DSSidebarThemeData.light({
    this.labelColor = Colors.black,
    this.labelSize = 16.0,
    this.activeBackgroundColor = Colors.white,
    this.backgroundColor = const Color.fromARGB(255, 248, 248, 248),
    this.activeColor = Colors.blue,
    this.disableColor = Colors.black,
    this.indicatorHeight = 40.0,
    this.indicatorWidth = 5.0,
    this.itemHeight = 50.0,
    this.listWidth = 150.0,
  });

  /// 暗色
  const DSSidebarThemeData.dark({
    this.labelColor = Colors.black,
    this.labelSize = 16.0,
    this.activeBackgroundColor = Colors.white,
    this.backgroundColor = const Color.fromARGB(255, 248, 248, 248),
    this.activeColor = Colors.blue,
    this.disableColor = Colors.black,
    this.indicatorHeight = 40.0,
    this.indicatorWidth = 5.0,
    this.itemHeight = 50.0,
    this.listWidth = 150.0,
  });

  /// 复制
  DSSidebarThemeData copyWith({
    double? labelSize,
    Color? labelColor,
    Color? activeBackgroundColor,
    Color? backgroundColor,
    Color? activeColor,
    Color? disableColor,
    double? indicatorWidth,
    double? indicatorHeight,
    double? itemHeight,
    double? listWidth,
  }) {
    return DSSidebarThemeData(
      labelSize: labelSize ?? this.labelSize,
      labelColor: labelColor ?? this.labelColor,
      activeBackgroundColor:
          activeBackgroundColor ?? this.activeBackgroundColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      activeColor: activeColor ?? this.activeColor,
      disableColor: disableColor ?? this.disableColor,
      indicatorHeight: indicatorHeight ?? this.indicatorHeight,
      indicatorWidth: indicatorWidth ?? this.indicatorWidth,
      itemHeight: itemHeight ?? this.itemHeight,
      listWidth: listWidth ?? this.listWidth,
    );
  }

  /// 合并
  DSSidebarThemeData merge(DSSidebarThemeData? other) {
    return copyWith(
      labelSize: other?.labelSize,
      labelColor: other?.labelColor,
      activeBackgroundColor: other?.activeBackgroundColor,
      backgroundColor: other?.backgroundColor,
      activeColor: other?.activeColor,
      disableColor: other?.disableColor,
      indicatorHeight: other?.indicatorHeight,
      indicatorWidth: other?.indicatorWidth,
      itemHeight: other?.itemHeight,
      listWidth: other?.listWidth,
    );
  }

  ///线性插值
  static DSSidebarThemeData lerp(
      DSSidebarThemeData? a, DSSidebarThemeData? b, double t) {
    return DSSidebarThemeData(
      labelSize: lerpDouble(a?.labelSize, b?.labelSize, t),
      labelColor: Color.lerp(a?.labelColor, b?.labelColor, t),
      activeBackgroundColor:
          Color.lerp(a?.activeBackgroundColor, b?.activeBackgroundColor, t),
      backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
      activeColor: Color.lerp(a?.activeColor, b?.activeColor, t),
      disableColor: Color.lerp(a?.disableColor, b?.disableColor, t),
      indicatorHeight: lerpDouble(a?.indicatorHeight, b?.indicatorHeight, t),
      indicatorWidth: lerpDouble(a?.indicatorWidth, b?.indicatorWidth, t),
      itemHeight: lerpDouble(a?.itemHeight, b?.itemHeight, t),
      listWidth: lerpDouble(a?.listWidth, b?.listWidth, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      labelSize,
      labelColor,
      activeBackgroundColor,
      backgroundColor,
      activeColor,
      disableColor,
      indicatorHeight,
      indicatorWidth,
      itemHeight,
      listWidth,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSSidebarThemeData &&
        other.labelSize == labelSize &&
        other.labelColor == labelColor &&
        other.activeBackgroundColor == activeBackgroundColor &&
        other.backgroundColor == backgroundColor &&
        other.activeColor == activeColor &&
        other.disableColor == disableColor &&
        other.indicatorHeight == indicatorHeight &&
        other.indicatorWidth == indicatorWidth &&
        other.itemHeight == itemHeight &&
        other.listWidth == listWidth;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>('labelSize', labelSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('labelColor', labelColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'activeBackgroundColor', activeBackgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'backgroundColor', backgroundColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('activeColor', activeColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('disableColor', disableColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'indicatorHeight', indicatorHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('indicatorWidth', indicatorWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('itemHeight', itemHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('listWidth', listWidth,
        defaultValue: null));
  }
}

///侧边导航主题
class DSSidebarTheme extends InheritedTheme {
  ///主题数据
  final DSSidebarThemeData data;

  ///构造
  const DSSidebarTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  ///上下文主题数据
  static DSSidebarThemeData of(BuildContext context) {
    final DSSidebarTheme? sidebarTheme =
        context.dependOnInheritedWidgetOfExactType<DSSidebarTheme>();
    return DSTheme.of(context).sidebarThemeData.merge(sidebarTheme?.data);
  }

  @override
  bool updateShouldNotify(DSSidebarTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSSidebarTheme(
      data: data,
      child: child,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
