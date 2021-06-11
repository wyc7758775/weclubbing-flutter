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

  ///
  final String? data;

  ///
  final InlineSpan? textSpan;

  /// t10-1
  final DSTextType? type;

  ///
  final TextStyle? style;

  ///
  final StrutStyle? strutStyle;

  ///
  final TextAlign? textAlign;

  ///
  final TextDirection? textDirection;

  ///
  final Locale? locale;

  ///
  final bool? softWrap;

  ///
  final TextOverflow? overflow;

  ///
  final double? textScaleFactor;

  ///
  final int? maxLines;

  ///
  final String? semanticsLabel;

  ///
  final TextWidthBasis? textWidthBasis;

  ///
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
