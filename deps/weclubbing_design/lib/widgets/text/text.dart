import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/theme_controller.dart';
import '../../theme/theme_config.dart';

part 'text_types.dart';

/// 视图
class DSText extends GetView<ThemeController> {
  /// 构造
  const DSText({
    Key? key,
    this.data,
    this.textSpan,
    this.type,
    this.style,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.textScaleFactor,
    this.maxLines,
    this.semanticsLabel,
    this.textWidthBasis,
    this.textHeightBehavior,
  }) : super(key: key);

  /// 文本
  final String? data;

  /// 文本集
  final InlineSpan? textSpan;

  /// 文本类型
  final DSTextType? type;

  /// 文本样式
  final TextStyle? style;

  ///
  final StrutStyle? strutStyle;

  /// 文本对齐
  final TextAlign? textAlign;

  /// 文本方向
  final TextDirection? textDirection;

  /// 语言
  final Locale? locale;

  /// 换行
  final bool? softWrap;

  /// 文本溢出
  final TextOverflow? overflow;

  /// 文本缩放
  final double? textScaleFactor;

  /// 最大行数
  final int? maxLines;

  /// 无障碍
  final String? semanticsLabel;

  /// 文本宽度基准
  final TextWidthBasis? textWidthBasis;

  /// 文本高度行为
  final ui.TextHeightBehavior? textHeightBehavior;

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value.customTheme.themeConfig;

  /// 样式
  TextStyle get styleFromType {
    TextStyle value;
    final textStyles = themeConfig.textStyles;
    switch (type) {
      case DSTextType.largeTitle:
        value = textStyles.largeTitle;
        break;
      case DSTextType.title1:
        value = textStyles.title1;
        break;
      case DSTextType.title2:
        value = textStyles.title2;
        break;
      case DSTextType.title3:
        value = textStyles.title3;
        break;
      case DSTextType.title4:
        value = textStyles.title4;
        break;
      case DSTextType.title5:
        value = textStyles.title5;
        break;
      case DSTextType.headline:
        value = textStyles.headline;
        break;
      case DSTextType.body:
        value = textStyles.body;
        break;
      case DSTextType.callout:
        value = textStyles.callout;
        break;
      case DSTextType.subheadline:
        value = textStyles.subheadline;
        break;
      case DSTextType.footnote:
        value = textStyles.footnote;
        break;
      case DSTextType.caption1:
        value = textStyles.caption1;
        break;
      case DSTextType.caption2:
        value = textStyles.caption2;
        break;
      default:
        value = const TextStyle();
        break;
    }
    return value;
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    if (textSpan != null) {
      return Text.rich(
        textSpan!,
        key: key,
        style: styleFromType.merge(style),
        strutStyle: strutStyle,
        textAlign: textAlign,
        textDirection: textDirection,
        locale: locale,
        softWrap: softWrap,
        overflow: overflow,
        textScaleFactor: textScaleFactor,
        maxLines: maxLines,
        semanticsLabel: semanticsLabel,
        textWidthBasis: textWidthBasis,
        textHeightBehavior: textHeightBehavior,
      );
    }
    return Text(
      data ?? '',
      key: key,
      style: styleFromType.merge(style),
      strutStyle: strutStyle,
      textAlign: textAlign,
      textDirection: textDirection,
      locale: locale,
      softWrap: softWrap,
      overflow: overflow,
      textScaleFactor: textScaleFactor,
      maxLines: maxLines,
      semanticsLabel: semanticsLabel,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
    );
  }
}
