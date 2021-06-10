import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/theme_controller.dart';
import '../../theme/theme_config.dart';

import 'text_view_types.dart';

/// 视图
class DSTextView extends GetView<ThemeController> {
  /// 构造
  const DSTextView({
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
  })  : assert(data != null || textSpan != null),
        super(key: key);

  ///
  final String? data;

  ///
  final InlineSpan? textSpan;

  /// t10-1
  final DSTextViewType? type;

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
      case DSTextViewType.t10:
        value = textStyles.t10;
        break;
      case DSTextViewType.t9:
        value = textStyles.t9;
        break;
      case DSTextViewType.t8:
        value = textStyles.t8;
        break;
      case DSTextViewType.t7:
        value = textStyles.t7;
        break;
      case DSTextViewType.t6:
        value = textStyles.t6;
        break;
      case DSTextViewType.t5:
        value = textStyles.t5;
        break;
      case DSTextViewType.t4:
        value = textStyles.t4;
        break;
      case DSTextViewType.t3:
        value = textStyles.t3;
        break;
      case DSTextViewType.t2:
        value = textStyles.t2;
        break;
      case DSTextViewType.t1:
        value = textStyles.t1;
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
      data!,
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
