import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/theme/theme_2.dart';

/// 设计规范-组件规范-步进器
class DSStepperThemeData with Diagnosticable {
  /// 文字背景颜色
  final Color? color;

  /// 按钮文字大小
  final double? fontSize;

  /// 按钮宽
  final double? buttonWidth;

  /// 按钮高
  final double? buttonHeight;

  /// 文字宽
  final double? contentWidth;

  /// 文字高
  final double? contentHeight;

  /// 边距
  final double? spacing;

  /// 圆角
  final double? borderRadius;

  /// 禁用颜色
  final Color? disableColor;

  /// 禁用文字颜色
  final Color? disableLabelColor;

  /// 按钮文字颜色
  final Color? labelColor;

  /// 构造
  DSStepperThemeData({
    this.color,
    this.fontSize,
    this.buttonWidth,
    this.buttonHeight,
    this.contentWidth,
    this.contentHeight,
    this.spacing,
    this.borderRadius,
    this.disableColor,
    this.disableLabelColor,
    this.labelColor,
  });

  /// 复制
  DSStepperThemeData copyWith({
    Color? color,
    double? fontSize,
    double? buttonWidth,
    double? buttonHeight,
    double? contentWidth,
    double? contentHeight,
    double? spacing,
    double? borderRadius,
    Color? disableColor,
    Color? disableLabelColor,
    Color? labelColor,
  }) {
    return DSStepperThemeData(
      color: color ?? this.color,
      fontSize: fontSize ?? this.fontSize,
      buttonWidth: buttonWidth ?? this.buttonWidth,
      buttonHeight: buttonHeight ?? this.buttonHeight,
      contentWidth: contentWidth ?? this.contentWidth,
      contentHeight: contentHeight ?? this.contentHeight,
      spacing: spacing ?? this.spacing,
      borderRadius: borderRadius ?? this.borderRadius,
      disableColor: disableColor ?? this.disableColor,
      disableLabelColor: disableLabelColor ?? this.disableLabelColor,
      labelColor: labelColor ?? this.labelColor,
    );
  }

  /// 合并
  DSStepperThemeData merge(DSStepperThemeData? other) {
    return copyWith(
      color: other?.color,
      fontSize: other?.fontSize,
      buttonWidth: other?.buttonWidth,
      buttonHeight: other?.buttonHeight,
      contentWidth: other?.contentWidth,
      contentHeight: other?.contentHeight,
      spacing: other?.spacing,
      borderRadius: other?.borderRadius,
      disableColor: other?.disableColor,
      disableLabelColor: other?.disableLabelColor,
      labelColor: other?.labelColor,
    );
  }

  /// 亮色
  const DSStepperThemeData.light({
    this.color = Colors.blue,
    this.fontSize = 20.0,
    this.buttonWidth = 50.0,
    this.buttonHeight = 50.0,
    this.borderRadius = 5.0,
    this.spacing = 10.0,
    this.labelColor = Colors.blue,
    this.disableColor = Colors.black26,
    this.disableLabelColor = Colors.black26,
    this.contentHeight = 50.0,
    this.contentWidth = 70.0,
  });

  /// 暗色
  const DSStepperThemeData.dark({
    this.color = Colors.blue,
    this.fontSize = 20.0,
    this.buttonWidth = 50.0,
    this.buttonHeight = 50.0,
    this.borderRadius = 5.0,
    this.spacing = 10.0,
    this.labelColor = Colors.blue,
    this.disableColor = Colors.black26,
    this.disableLabelColor = Colors.black26,
    this.contentHeight = 50.0,
    this.contentWidth = 70.0,
  });

  ///线性插值
  static DSStepperThemeData lerp(
      DSStepperThemeData? a, DSStepperThemeData? b, double t) {
    return DSStepperThemeData(
      color: Color.lerp(a?.color, b?.color, t),
      fontSize: lerpDouble(a?.fontSize, b?.fontSize, t),
      buttonWidth: lerpDouble(a?.buttonWidth, b?.buttonWidth, t),
      buttonHeight: lerpDouble(a?.buttonHeight, b?.buttonHeight, t),
      borderRadius: lerpDouble(a?.borderRadius, b?.borderRadius, t),
      spacing: lerpDouble(a?.spacing, b?.spacing, t),
      labelColor: Color.lerp(a?.labelColor, b?.labelColor, t),
      disableColor: Color.lerp(a?.disableColor, b?.disableColor, t),
      disableLabelColor:
          Color.lerp(a?.disableLabelColor, b?.disableLabelColor, t),
      contentHeight: lerpDouble(a?.contentHeight, b?.contentHeight, t),
      contentWidth: lerpDouble(a?.contentWidth, b?.contentWidth, t),
    );
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      color,
      fontSize,
      buttonWidth,
      buttonHeight,
      contentWidth,
      contentHeight,
      spacing,
      borderRadius,
      disableColor,
      disableLabelColor,
      labelColor,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other.runtimeType != runtimeType) return false;
    return other is DSStepperThemeData &&
        other.color == color &&
        other.fontSize == fontSize &&
        other.buttonWidth == buttonWidth &&
        other.buttonHeight == buttonHeight &&
        other.contentWidth == contentWidth &&
        other.contentHeight == contentHeight &&
        other.spacing == spacing &&
        other.borderRadius == borderRadius &&
        other.disableColor == disableColor &&
        other.labelColor == labelColor &&
        other.disableLabelColor == disableLabelColor;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
        .add(DiagnosticsProperty<Color>('color', color, defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('fontSize', fontSize, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('buttonWidth', buttonWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('buttonHeight', buttonHeight,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('contentWidth', contentWidth,
        defaultValue: null));
    properties.add(DiagnosticsProperty<double>('contentHeight', contentHeight,
        defaultValue: null));
    properties.add(
        DiagnosticsProperty<double>('spacing', spacing, defaultValue: null));
    properties.add(DiagnosticsProperty<double>('borderRadius', borderRadius,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('disableColor', disableColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>('labelColor', labelColor,
        defaultValue: null));
    properties.add(DiagnosticsProperty<Color>(
        'disableLabelColor', disableLabelColor,
        defaultValue: null));
  }
}

///步进器主题
class DSStepperTheme extends InheritedTheme {
  /// 主题数据
  final DSStepperThemeData data;

  ///构造
  const DSStepperTheme({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  ///合并构造
  static Widget merge({
    Key? key,
    DSStepperThemeData? data,
    required Widget child,
  }) {
    return Builder(
      builder: (BuildContext context) {
        return DSStepperTheme(
          key: key,
          data: DSStepperTheme.of(context).merge(data),
          child: child,
        );
      },
    );
  }

  ///上下文搜索
  static DSStepperThemeData of(BuildContext context) {
    final DSStepperTheme? stepperTheme =
        context.dependOnInheritedWidgetOfExactType<DSStepperTheme>();
    return DSTheme.of(context).stepperThemeData.merge(stepperTheme?.data);
  }

  @override
  bool updateShouldNotify(DSStepperTheme oldWidget) {
    return data != oldWidget.data;
  }

  @override
  Widget wrap(BuildContext context, Widget child) {
    return DSStepperTheme(data: data, child: child);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    data.debugFillProperties(properties);
  }
}
