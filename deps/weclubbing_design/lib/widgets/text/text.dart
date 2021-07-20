import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

part 'text_theme.dart';

part 'text_types.dart';

/// 视图
class DSText extends StatelessWidget {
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
  final TextHeightBehavior? textHeightBehavior;

  /// 样式
  TextStyle getStyleWithType(BuildContext context) {
    final textThemeData = DSTextTheme.of(context);
    TextStyle? value;
    switch (type) {
      case DSTextType.largeTitle:
        value = textThemeData.largeTitle;
        break;
      case DSTextType.title1:
        value = textThemeData.title1;
        break;
      case DSTextType.title2:
        value = textThemeData.title2;
        break;
      case DSTextType.title3:
        value = textThemeData.title3;
        break;
      case DSTextType.title4:
        value = textThemeData.title4;
        break;
      case DSTextType.title5:
        value = textThemeData.title5;
        break;
      case DSTextType.headline:
        value = textThemeData.headline;
        break;
      case DSTextType.body:
        value = textThemeData.body;
        break;
      case DSTextType.callout:
        value = textThemeData.callout;
        break;
      case DSTextType.subheadline:
        value = textThemeData.subheadline;
        break;
      case DSTextType.footnote:
        value = textThemeData.footnote;
        break;
      case DSTextType.caption1:
        value = textThemeData.caption1;
        break;
      case DSTextType.caption2:
        value = textThemeData.caption2;
        break;
      case DSTextType.largeNumberRed:
        value = textThemeData.largeNumberRed;
        break;
      case DSTextType.largeNumberBlue:
        value = textThemeData.largeNumberBlue;
        break;
      default:
        value = textThemeData.body;
        break;
    }
    return (value ?? const TextStyle()).merge(style);
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    final styleWithType = getStyleWithType(context);
    if (textSpan != null) {
      return Text.rich(
        textSpan!,
        key: key,
        style: styleWithType,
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
      style: styleWithType,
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
