import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../weclubbing_design.dart';

/// 输入框主题
class DSFieldThemeData with Diagnosticable {
  /// 输入框横向边距
  final double? paddingHorizontal;

  /// 输入框纵向边距
  final double? paddingVertical;

  /// 标题离输入框间距
  final double? paddingContent;

  /// 标题文本颜色
  final Color? titleColor;

  /// 标题文本大小
  final double? titleSize;

  /// 输入文字颜色
  final Color? inputColor;

  /// 输入文字大小
  final double? inputSize;

  /// 提示文字颜色
  final Color? hintColor;

  /// 提示文字大小
  final double? hintSize;

  /// 标题文本宽
  final double? titleWidth;

  /// 背景颜色
  final Color? backgroundColor;

  /// 禁用颜色
  final Color? disableColor;

  /// 错误提示颜色
  final Color? errorColor;

  /// 错误提示大小
  final double? errorSize;

  /// 长度提示颜色
  final Color? lengthColor;

  /// 长度提示大小
  final double? lengthSize;

  /// 长度错误提示颜色
  final Color? lengthErrorColor;

  /// 文本域最小高度
  final double? areaHeight;

  /// 文本域背景颜色
  final Color? areaColor;

  /// 文本域圆角
  final double? areaRadius;

  /// 文本域内间距
  final double? areaPadding;

  /// 密码框大小
  final double? passwordSize;

  /// 密码框圆角
  final double? passwordRadius;

  /// 密码框背景颜色
  final Color? passwordColor;

  /// 密码框间距
  final double? passwordPadding;

  /// 密码框底框粗细
  final double? passwordBorder;

  /// 密码框底框颜色
  final Color? passwordBorderColor;

  /// 构造
  DSFieldThemeData({
    this.paddingHorizontal,
    this.paddingVertical,
    this.titleColor,
    this.titleSize,
    this.inputColor,
    this.inputSize,
    this.hintColor,
    this.hintSize,
    this.titleWidth,
    this.backgroundColor,
    this.disableColor,
    this.paddingContent,
    this.errorColor,
    this.errorSize,
    this.lengthColor,
    this.lengthSize,
    this.lengthErrorColor,
    this.areaHeight,
    this.areaColor,
    this.areaRadius,
    this.areaPadding,
    this.passwordSize,
    this.passwordRadius,
    this.passwordColor,
    this.passwordPadding,
    this.passwordBorder,
    this.passwordBorderColor,
  });

  /// 亮色
  const DSFieldThemeData.light({
    this.paddingHorizontal = 12,
    this.paddingVertical = 10,
    this.titleColor = Colors.black,
    this.titleSize = 14.0,
    this.inputColor = Colors.black,
    this.inputSize = 14.0,
    this.hintColor = const Color(0xffDADEE2),
    this.hintSize = 14.0,
    this.titleWidth = 60.0,
    this.backgroundColor = Colors.white,
    this.disableColor = const Color(0xffaaaaaa),
    this.paddingContent = 20.0,
    this.errorColor = const Color(0xffFF3B30),
    this.errorSize = 12.0,
    this.lengthColor = const Color(0xffDADEE2),
    this.lengthSize = 12.0,
    this.lengthErrorColor = const Color(0xffFF3B30),
    this.areaHeight = 88.0,
    this.areaColor = const Color(0xffF8F8F8),
    this.areaRadius = 12.0,
    this.areaPadding = 5.0,
    this.passwordSize = 44.0,
    this.passwordRadius = 8.0,
    this.passwordColor = const Color(0xffF1F2F5),
    this.passwordPadding = 4.0,
    this.passwordBorder = 2,
    this.passwordBorderColor = const Color(0xff27292B),
  });

  /// 暗色
  const DSFieldThemeData.dark({
    this.paddingHorizontal = 12,
    this.paddingVertical = 10,
    this.titleColor = Colors.black,
    this.titleSize = 14.0,
    this.inputColor = Colors.black,
    this.inputSize = 14.0,
    this.hintColor = const Color(0xffDADEE2),
    this.hintSize = 14.0,
    this.titleWidth = 60.0,
    this.backgroundColor = Colors.white,
    this.disableColor = const Color(0xffaaaaaa),
    this.paddingContent = 20.0,
    this.errorColor = const Color(0xffFF3B30),
    this.errorSize = 12.0,
    this.lengthColor = const Color(0xffDADEE2),
    this.lengthSize = 12.0,
    this.lengthErrorColor = const Color(0xffFF3B30),
    this.areaHeight = 88.0,
    this.areaColor = const Color(0xffF8F8F8),
    this.areaRadius = 12.0,
    this.areaPadding = 5.0,
    this.passwordSize = 44.0,
    this.passwordRadius = 8.0,
    this.passwordColor = const Color(0xffF1F2F5),
    this.passwordPadding = 4.0,
    this.passwordBorder = 2,
    this.passwordBorderColor = const Color(0xff27292B),
  });

  /// 复制
  DSFieldThemeData copyWith({
    double? paddingHorizontal,
    double? paddingVertical,
    Color? titleColor,
    double? titleSize,
    Color? inputColor,
    double? inputSize,
    Color? hintColor,
    double? hintSize,
    double? titleWidth,
    Color? backgroundColor,
    Color? disableColor,
    double? paddingContent,
    Color? errorColor,
    double? errorSize,
    Color? lengthColor,
    double? lengthSize,
    Color? lengthErrorColor,
    double? areaHeight,
    Color? areaColor,
    double? areaRadius,
    double? areaPadding,
    double? passwordSize,
    double? passwordRadius,
    Color? passwordColor,
    double? passwordPadding,
    double? passwordBorder,
    Color? passwordBorderColor,
  }) {
    return DSFieldThemeData(
      paddingHorizontal: paddingHorizontal ?? this.paddingHorizontal,
      paddingVertical: paddingVertical ?? this.paddingVertical,
      titleColor: titleColor ?? this.titleColor,
      titleSize: titleSize ?? this.titleSize,
      inputColor: inputColor ?? this.inputColor,
      inputSize: inputSize ?? this.inputSize,
      hintColor: hintColor ?? this.hintColor,
      hintSize: hintSize ?? this.hintSize,
      titleWidth: titleWidth ?? this.titleWidth,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      disableColor: disableColor ?? this.disableColor,
      paddingContent: paddingContent ?? this.paddingContent,
      errorColor: errorColor ?? this.errorColor,
      errorSize: errorSize ?? this.errorSize,
      lengthColor: lengthColor ?? this.lengthColor,
      lengthSize: lengthSize ?? this.lengthSize,
      lengthErrorColor: lengthErrorColor ?? this.lengthErrorColor,
      areaHeight: areaHeight ?? this.areaHeight,
      areaColor: areaColor ?? this.areaColor,
      areaRadius: areaRadius ?? this.areaRadius,
      areaPadding: areaPadding ?? this.areaPadding,
      passwordSize: passwordSize ?? this.passwordSize,
      passwordRadius: passwordRadius ?? this.passwordRadius,
      passwordColor: passwordColor ?? this.passwordColor,
      passwordPadding: passwordPadding ?? this.passwordPadding,
      passwordBorder: passwordBorder ?? this.passwordBorder,
      passwordBorderColor: passwordBorderColor ?? this.passwordBorderColor,
    );
  }

  /// 合并
  DSFieldThemeData merge(DSFieldThemeData? other) {
    return copyWith(
      paddingHorizontal: other?.paddingHorizontal,
      paddingVertical: other?.paddingVertical,
      titleColor: other?.titleColor,
      titleSize: other?.titleSize,
      inputColor: other?.inputColor,
      inputSize: other?.inputSize,
      hintColor: other?.hintColor,
      hintSize: other?.hintSize,
      titleWidth: other?.titleWidth,
      backgroundColor: other?.backgroundColor,
      disableColor: other?.disableColor,
      paddingContent: other?.paddingContent,
      errorColor: other?.errorColor,
      errorSize: other?.errorSize,
      lengthColor: other?.lengthColor,
      lengthSize: other?.lengthSize,
      lengthErrorColor: other?.lengthErrorColor,
      areaHeight: other?.areaHeight,
      areaColor: other?.areaColor,
      areaRadius: other?.areaRadius,
      areaPadding: other?.areaPadding,
      passwordSize: other?.passwordSize,
      passwordRadius: other?.passwordRadius,
      passwordColor: other?.passwordColor,
      passwordPadding: other?.passwordPadding,
      passwordBorder: other?.passwordBorder,
      passwordBorderColor: other?.passwordBorderColor,
    );
  }

  /// 线性插值
  static DSFieldThemeData lerp(
      DSFieldThemeData? a, DSFieldThemeData? b, double t) {
    return DSFieldThemeData(
      paddingHorizontal:
          lerpDouble(a?.paddingHorizontal, b?.paddingHorizontal, t),
      paddingVertical: lerpDouble(a?.paddingVertical, b?.paddingVertical, t),
      titleColor: Color.lerp(a?.titleColor, b?.titleColor, t),
      titleSize: lerpDouble(a?.titleSize, b?.titleSize, t),
      inputColor: Color.lerp(a?.inputColor, b?.inputColor, t),
      inputSize: lerpDouble(a?.inputSize, b?.inputSize, t),
      hintColor: Color.lerp(a?.hintColor, b?.hintColor, t),
      titleWidth: lerpDouble(a?.titleWidth, b?.titleWidth, t),
      disableColor: Color.lerp(a?.disableColor, b?.disableColor, t),
      paddingContent: lerpDouble(a?.paddingContent, b?.paddingContent, t),
      errorColor: Color.lerp(a?.errorColor, b?.errorColor, t),
      errorSize: lerpDouble(a?.errorSize, b?.errorSize, t),
      lengthColor: Color.lerp(a?.lengthColor, b?.lengthColor, t),
      lengthSize: lerpDouble(a?.lengthSize, b?.lengthSize, t),
      lengthErrorColor: Color.lerp(a?.lengthErrorColor, b?.lengthErrorColor, t),
      areaHeight: lerpDouble(a?.areaHeight, b?.areaHeight, t),
      areaColor: Color.lerp(a?.areaColor, b?.areaColor, t),
      areaRadius: lerpDouble(a?.areaRadius, b?.areaRadius, t),
      areaPadding: lerpDouble(a?.areaPadding, b?.areaPadding, t),
      passwordSize: lerpDouble(a?.passwordSize, b?.passwordSize, t),
      passwordRadius: lerpDouble(a?.passwordRadius, b?.passwordRadius, t),
      passwordColor: Color.lerp(a?.passwordColor, b?.passwordColor, t),
      passwordPadding: lerpDouble(a?.passwordPadding, b?.passwordPadding, t),
      passwordBorderColor:
          Color.lerp(a?.passwordBorderColor, b?.passwordBorderColor, t),
      passwordBorder: lerpDouble(a?.passwordBorder, b?.passwordBorder, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      paddingHorizontal,
      paddingVertical,
      titleColor,
      titleSize,
      inputColor,
      inputSize,
      hintColor,
      hintSize,
      titleWidth,
      backgroundColor,
      disableColor,
      paddingContent,
      errorColor,
      errorSize,
      lengthSize,
      lengthColor,
      lengthErrorColor,
      areaColor,
      areaHeight,
      areaRadius,
      areaPadding,
      passwordRadius,
      passwordBorder,
      passwordRadius,
      passwordBorderColor,
      passwordPadding,
      passwordSize,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSFieldThemeData &&
        other.paddingHorizontal == paddingHorizontal &&
        other.paddingVertical == paddingVertical &&
        other.titleColor == titleColor &&
        other.titleSize == titleSize &&
        other.inputColor == inputColor &&
        other.inputSize == inputSize &&
        other.hintColor == hintColor &&
        other.hintSize == hintSize &&
        other.titleWidth == titleWidth &&
        other.backgroundColor == backgroundColor &&
        other.disableColor == disableColor &&
        other.paddingContent == paddingContent &&
        other.errorSize == errorSize &&
        other.errorColor == errorColor &&
        other.lengthColor == lengthColor &&
        other.lengthSize == lengthSize &&
        other.lengthErrorColor == lengthErrorColor &&
        other.areaRadius == areaRadius &&
        other.areaHeight == areaHeight &&
        other.areaColor == areaColor &&
        other.areaPadding == areaPadding &&
        other.passwordSize == passwordSize &&
        other.passwordPadding == passwordPadding &&
        other.passwordBorderColor == passwordBorderColor &&
        other.passwordRadius == passwordRadius &&
        other.passwordBorder == passwordBorder &&
        other.passwordColor == passwordColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<double>(
        'paddingHorizontal', paddingHorizontal,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'paddingVertical', paddingVertical,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('titleColor', titleColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('titleSize', titleSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('inputColor', inputColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('inputSize', inputSize,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('hintColor', hintColor, defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('hintSize', hintSize, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('titleWidth', titleWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('disableColor', disableColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('paddingContent', paddingContent,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('errorColor', errorColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('errorSize', errorSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('lengthColor', lengthColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('lengthSize', lengthSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'lengthErrorColor', lengthErrorColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('areaHeight', areaHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('areaRadius', areaRadius,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<Color>('areaColor', areaColor, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('areaPadding', areaPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('passwordSize', passwordSize,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('passwordRadius', passwordRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('passwordBorder', passwordBorder,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>(
        'passwordPadding', passwordPadding,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('passwordColor', passwordColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'passwordBorderColor', passwordBorderColor,
        defaultValue: null));
  }
}

/// 输入框主题
class DSFieldTheme extends InheritedTheme {
  /// 构造
  const DSFieldTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  /// 主题数据
  final DSFieldThemeData data;

  /// 上下文主题数据
  static DSFieldThemeData of(BuildContext context) {
    final DSFieldTheme? fieldTheme =
        context.dependOnInheritedWidgetOfExactType<DSFieldTheme>();
    // return fieldTheme?.data ?? DSTheme.of(context).fieldThemeData;
    return DSTheme.of(context).fieldThemeData.merge(fieldTheme?.data);
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSFieldTheme(data: data, child: child);
  }

  @override
  bool updateShouldNotify(DSFieldTheme oldWidget) => data != oldWidget.data;
}
