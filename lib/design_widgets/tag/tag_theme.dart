import 'package:flutter/material.dart';

/// 设计规范-组件规范-标签规范
class DSTagTheme {
  /// 构造
  DSTagTheme({
    required this.tagPaddingHorizontal,
    required this.tagPaddingVertical,
    required this.tagTextColor,
    required this.tagFontSize,
    required this.tagTextLineHeight,
    required this.tagBorderRadius,
    required this.tagMediumPaddingHorizontal,
    required this.tagMediumPaddingVertical,
    required this.tagLargePaddingHorizontal,
    required this.tagLargePaddingVertical,
    required this.tagLargeBorderRadius,
    required this.tagLargeFontSize,
    required this.tagRoundBorderRadius,
    required this.tagDangerColor,
    required this.tagPrimaryColor,
    required this.tagSuccessColor,
    required this.tagWarningColor,
    required this.tagNormalColor,
    required this.tagPlainBackgroundColor,
  });

  /// 横向内边距
  final double tagPaddingHorizontal;

  /// 纵向内边距
  final double tagPaddingVertical;

  /// 文字颜色
  final Color tagTextColor;

  /// 文字大小
  final double tagFontSize;

  /// 文字行高
  final double tagTextLineHeight;

  /// 圆角
  final double tagBorderRadius;

  /// 中号-横向内边距
  final double tagMediumPaddingHorizontal;

  /// 中号-纵向内边距
  final double tagMediumPaddingVertical;

  /// 大号-横向内边距
  final double tagLargePaddingHorizontal;

  /// 大号-纵向内边距
  final double tagLargePaddingVertical;

  /// 大号-圆角
  final double tagLargeBorderRadius;

  /// 大号-文字大小
  final double tagLargeFontSize;

  /// 圆形圆角
  final double tagRoundBorderRadius;

  /// 危险颜色
  final Color tagDangerColor;

  /// 主要颜色
  final Color tagPrimaryColor;

  /// 成功颜色
  final Color tagSuccessColor;

  /// 警告颜色
  final Color tagWarningColor;

  /// 默认颜色
  final Color tagNormalColor;

  /// 空心背景
  final Color tagPlainBackgroundColor;

  /// 复制
  DSTagTheme copyWith({
    double? tagPaddingHorizontal,
    double? tagPaddingVertical,
    Color? tagTextColor,
    double? tagFontSize,
    double? tagTextLineHeight,
    double? tagBorderRadius,
    double? tagMediumPaddingHorizontal,
    double? tagMediumPaddingVertical,
    double? tagLargePaddingHorizontal,
    double? tagLargePaddingVertical,
    double? tagLargeBorderRadius,
    double? tagLargeFontSize,
    double? tagRoundBorderRadius,
    Color? tagDangerColor,
    Color? tagPrimaryColor,
    Color? tagSuccessColor,
    Color? tagWarningColor,
    Color? tagNormalColor,
    Color? tagPlainBackgroundColor,
  }) {
    return DSTagTheme(
      tagPaddingHorizontal: tagPaddingHorizontal ?? this.tagPaddingHorizontal,
      tagPaddingVertical: tagPaddingVertical ?? this.tagPaddingVertical,
      tagTextColor: tagTextColor ?? this.tagTextColor,
      tagFontSize: tagFontSize ?? this.tagFontSize,
      tagTextLineHeight: tagTextLineHeight ?? this.tagTextLineHeight,
      tagBorderRadius: tagBorderRadius ?? this.tagBorderRadius,
      tagMediumPaddingHorizontal:
          tagMediumPaddingHorizontal ?? this.tagMediumPaddingHorizontal,
      tagMediumPaddingVertical:
          tagMediumPaddingVertical ?? this.tagMediumPaddingVertical,
      tagLargePaddingHorizontal:
          tagLargePaddingHorizontal ?? this.tagLargePaddingHorizontal,
      tagLargePaddingVertical:
          tagLargePaddingVertical ?? this.tagLargePaddingVertical,
      tagLargeBorderRadius: tagLargeBorderRadius ?? this.tagLargeBorderRadius,
      tagLargeFontSize: tagLargeFontSize ?? this.tagLargeFontSize,
      tagRoundBorderRadius: tagRoundBorderRadius ?? this.tagRoundBorderRadius,
      tagDangerColor: tagDangerColor ?? this.tagDangerColor,
      tagPrimaryColor: tagPrimaryColor ?? this.tagPrimaryColor,
      tagSuccessColor: tagSuccessColor ?? this.tagSuccessColor,
      tagWarningColor: tagWarningColor ?? this.tagWarningColor,
      tagNormalColor: tagNormalColor ?? this.tagNormalColor,
      tagPlainBackgroundColor:
          tagPlainBackgroundColor ?? this.tagPlainBackgroundColor,
    );
  }

  /// 合并
  DSTagTheme merge(DSTagTheme? other) {
    return copyWith(
      tagPaddingHorizontal: other?.tagPaddingHorizontal,
      tagPaddingVertical: other?.tagPaddingVertical,
      tagTextColor: other?.tagTextColor,
      tagFontSize: other?.tagFontSize,
      tagTextLineHeight: other?.tagTextLineHeight,
      tagBorderRadius: other?.tagBorderRadius,
      tagMediumPaddingHorizontal: other?.tagMediumPaddingHorizontal,
      tagMediumPaddingVertical: other?.tagMediumPaddingVertical,
      tagLargePaddingHorizontal: other?.tagLargePaddingHorizontal,
      tagLargePaddingVertical: other?.tagLargePaddingVertical,
      tagLargeBorderRadius: other?.tagLargeBorderRadius,
      tagLargeFontSize: other?.tagLargeFontSize,
      tagRoundBorderRadius: other?.tagRoundBorderRadius,
      tagDangerColor: other?.tagDangerColor,
      tagPrimaryColor: other?.tagPrimaryColor,
      tagSuccessColor: other?.tagSuccessColor,
      tagWarningColor: other?.tagWarningColor,
      tagNormalColor: other?.tagNormalColor,
      tagPlainBackgroundColor: other?.tagPlainBackgroundColor,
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
        'tagPaddingHorizontal': tagPaddingHorizontal,
        'tagPaddingVertical': tagPaddingVertical,
        'tagTextColor': tagTextColor,
        'tagFontSize': tagFontSize,
        'tagTextLineHeight': tagTextLineHeight,
        'tagBorderRadius': tagBorderRadius,
        'tagMediumPaddingHorizontal': tagMediumPaddingHorizontal,
        'tagMediumPaddingVertical': tagMediumPaddingVertical,
        'tagLargePaddingHorizontal': tagLargePaddingHorizontal,
        'tagLargePaddingVertical': tagLargePaddingVertical,
        'tagLargeBorderRadius': tagLargeBorderRadius,
        'tagLargeFontSize': tagLargeFontSize,
        'tagRoundBorderRadius': tagRoundBorderRadius,
        'tagDangerColor': tagDangerColor,
        'tagPrimaryColor': tagPrimaryColor,
        'tagSuccessColor': tagSuccessColor,
        'tagWarningColor': tagWarningColor,
        'tagNormalColor': tagNormalColor,
        'tagPlainBackgroundColor': tagPlainBackgroundColor,
      };
}
