import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 视图
class DSTextView extends GetView<ThemeController> {
  /// 构造
  const DSTextView({
    Key? key,
    this.text,
    this.type = DSTextViewType.t5,
    this.styles,
    this.locale,
    this.children,
  }) : super(key: key);

  /// 文字字符
  final String? text;

  /// t10-1
  final DSTextViewType type;

  /// 样式
  final DSTextViewStyles? styles;

  /// 语言
  final Locale? locale;

  /// 文字列表
  final List<InlineSpan>? children;

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value!.customTheme.themeConfig;

  /// null safety
  DSTextViewStyles get _styles => styles ?? DSTextViewStyles();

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
    }
    return value;
  }

  /// 样式
  TextStyle get style {
    return styleFromType.merge(TextStyle(
      color: _styles.color ?? styleFromType.color ?? Colors.black,
      backgroundColor: _styles.backgroundColor ?? Colors.transparent,
      fontSize: _styles.fontSize ?? styleFromType.fontSize ?? 16,
      fontWeight: _styles.nativeFontWeight,
      fontStyle: _styles.nativeFontStyle,
      letterSpacing: _styles.letterSpacing,
      wordSpacing: _styles.wordSpacing,
      textBaseline: _styles.nativeTextBaseline,
      height: _styles.lineHeight,
      // foreground: foreground,
      // background: background,
      shadows: _styles.nativeShadowList,
      fontFeatures: _styles.nativeFontFeatureList,
      decoration: _styles.nativeTextDecoration,
      decorationColor: _styles.textDecorationColor,
      decorationStyle: _styles.nativeTextDecorationStyle,
      fontFamily: _styles.fontFamily,
      fontFamilyFallback: _styles.fontFamilyFallback,
      package: _styles.fontFamilyPackage,
    ));
  }

  /// 换行
  bool get wrap {
    bool value;
    switch (_styles.wrap) {
      case DSTextViewWrap.wrap:
        value = true;
        break;
      case DSTextViewWrap.nowrap:
        value = false;
        break;
      default:
        value = true;
    }
    return value;
  }

  /// 超出
  TextOverflow get overflow {
    TextOverflow value;
    switch (_styles.overflow) {
      case DSTextViewOverflow.clip:
        value = TextOverflow.clip;
        break;
      case DSTextViewOverflow.fade:
        value = TextOverflow.fade;
        break;
      case DSTextViewOverflow.ellipsis:
        value = TextOverflow.ellipsis;
        break;
      case DSTextViewOverflow.visible:
        value = TextOverflow.visible;
        break;
      default:
        value = TextOverflow.visible;
    }
    return value;
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    if (children != null && children!.isNotEmpty) {
      return RichText(
        text: TextSpan(
          text: text,
          style: style,
          children: children,
        ),
        strutStyle: _styles.strutStyle,
        textAlign: _styles.nativeTextAlign,
        textDirection: _styles.nativeTextDirection,
        locale: locale,
        softWrap: wrap,
        overflow: overflow,
        textScaleFactor: _styles.scaleFactor,
        maxLines: _styles.maxLines,
        // String semanticsLabel,
        textWidthBasis: _styles.nativeTextWidthBasis,
      );
    }
    final styledWidget = Styled.text(
      text!,
      style: style,
      strutStyle: _styles.strutStyle,
      textAlign: _styles.nativeTextAlign,
      textDirection: _styles.nativeTextDirection,
      locale: locale,
      softWrap: wrap,
      overflow: overflow,
      textScaleFactor: _styles.scaleFactor,
      maxLines: _styles.maxLines,
      // String semanticsLabel,
      textWidthBasis: _styles.nativeTextWidthBasis,
    );
    return styledWidget;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DiagnosticsProperty<String>('text', text));
    properties.add(DiagnosticsProperty<DSTextViewType>('type', type));
    properties.add(DiagnosticsProperty<DSTextViewStyles>('styles', styles));
    properties.add(DiagnosticsProperty<Locale>('locale', locale));
    properties.add(DiagnosticsProperty<List<InlineSpan>>('children', children));
  }
}
