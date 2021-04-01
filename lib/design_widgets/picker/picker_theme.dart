import 'package:flutter/material.dart';

/// 设计规范-组件规范-选择器规范
class DSPickerTheme {
  /// 构造
  DSPickerTheme({
    required this.pickerBackgroundColor,
    required this.pickerToolbarHeight,
    required this.pickerTitleFontSize,
    required this.pickerTitleLineHeight,
    required this.pickerActionPadding,
    required this.pickerActionFontSize,
    required this.pickerConfirmActionColor,
    required this.pickerCancelActionColor,
    required this.pickerOptionFontSize,
    required this.pickerOptionTextColor,
    required this.pickerOptionDisabledOpacity,
    required this.pickerLoadingIconColor,
    required this.pickerLoadingMaskColor,
  });

  ///
  final Color pickerBackgroundColor;

  ///
  final double pickerToolbarHeight;

  ///
  final double pickerTitleFontSize;

  ///
  final double pickerTitleLineHeight;

  ///
  final double pickerActionPadding;

  ///
  final double pickerActionFontSize;

  ///
  final Color pickerConfirmActionColor;

  ///
  final Color pickerCancelActionColor;

  ///
  final double pickerOptionFontSize;

  ///
  final Color pickerOptionTextColor;

  ///
  final double pickerOptionDisabledOpacity;

  ///
  final Color pickerLoadingIconColor;

  ///
  final Color pickerLoadingMaskColor;

  /// 复制
  DSPickerTheme copyWith({
    Color? pickerBackgroundColor,
    double? pickerToolbarHeight,
    double? pickerTitleFontSize,
    double? pickerTitleLineHeight,
    double? pickerActionPadding,
    double? pickerActionFontSize,
    Color? pickerConfirmActionColor,
    Color? pickerCancelActionColor,
    double? pickerOptionFontSize,
    Color? pickerOptionTextColor,
    double? pickerOptionDisabledOpacity,
    Color? pickerLoadingIconColor,
    Color? pickerLoadingMaskColor,
  }) {
    return DSPickerTheme(
      pickerBackgroundColor:
          pickerBackgroundColor ?? this.pickerBackgroundColor,
      pickerToolbarHeight: pickerToolbarHeight ?? this.pickerToolbarHeight,
      pickerTitleFontSize: pickerTitleFontSize ?? this.pickerTitleFontSize,
      pickerTitleLineHeight:
          pickerTitleLineHeight ?? this.pickerTitleLineHeight,
      pickerActionPadding: pickerActionPadding ?? this.pickerActionPadding,
      pickerActionFontSize: pickerActionFontSize ?? this.pickerActionFontSize,
      pickerConfirmActionColor:
          pickerConfirmActionColor ?? this.pickerConfirmActionColor,
      pickerCancelActionColor:
          pickerCancelActionColor ?? this.pickerCancelActionColor,
      pickerOptionFontSize: pickerOptionFontSize ?? this.pickerOptionFontSize,
      pickerOptionTextColor:
          pickerOptionTextColor ?? this.pickerOptionTextColor,
      pickerOptionDisabledOpacity:
          pickerOptionDisabledOpacity ?? this.pickerOptionDisabledOpacity,
      pickerLoadingIconColor:
          pickerLoadingIconColor ?? this.pickerLoadingIconColor,
      pickerLoadingMaskColor:
          pickerLoadingMaskColor ?? this.pickerLoadingMaskColor,
    );
  }

  /// 合并
  DSPickerTheme merge(DSPickerTheme? other) {
    return copyWith(
      pickerBackgroundColor: other?.pickerBackgroundColor,
      pickerToolbarHeight: other?.pickerToolbarHeight,
      pickerTitleFontSize: other?.pickerTitleFontSize,
      pickerTitleLineHeight: other?.pickerTitleLineHeight,
      pickerActionPadding: other?.pickerActionPadding,
      pickerActionFontSize: other?.pickerActionFontSize,
      pickerConfirmActionColor: other?.pickerConfirmActionColor,
      pickerCancelActionColor: other?.pickerCancelActionColor,
      pickerOptionFontSize: other?.pickerOptionFontSize,
      pickerOptionTextColor: other?.pickerOptionTextColor,
      pickerOptionDisabledOpacity: other?.pickerOptionDisabledOpacity,
      pickerLoadingIconColor: other?.pickerLoadingIconColor,
      pickerLoadingMaskColor: other?.pickerLoadingMaskColor,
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
        "pickerBackgroundColor": pickerBackgroundColor,
        "pickerToolbarHeight": pickerToolbarHeight,
        "pickerTitleFontSize": pickerTitleFontSize,
        "pickerTitleLineHeight": pickerTitleLineHeight,
        "pickerActionPadding": pickerActionPadding,
        "pickerActionFontSize": pickerActionFontSize,
        "pickerConfirmActionColor": pickerConfirmActionColor,
        "pickerCancelActionColor": pickerCancelActionColor,
        "pickerOptionFontSize": pickerOptionFontSize,
        "pickerOptionTextColor": pickerOptionTextColor,
        "pickerOptionDisabledOpacity": pickerOptionDisabledOpacity,
        "pickerLoadingIconColor": pickerLoadingIconColor,
        "pickerLoadingMaskColor": pickerLoadingMaskColor,
      };
}
