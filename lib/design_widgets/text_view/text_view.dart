import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/design_widgets/text_view/text_view_styles_types.dart';
import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';

/// 视图
class TextView extends GetView<ThemeController> {
  /// 文字字符
  final String? text;

  /// t10-1
  final TextViewType type;

  /// 样式
  final TextViewStyles? styles;

  ///
  final Locale? locale;

  /// 文字列表
  final List<InlineSpan>? children;

  /// 构造
  const TextView({
    Key? key,
    this.text,
    this.type = TextViewType.t5,
    this.styles,
    this.locale,
    this.children,
  }) : super(key: key);

  /// 样式
  TextStyle get styleFromType {
    TextStyle value;
    final textStyles =
        controller.themeModel.value!.customTheme.themeConfig.textStyles;
    switch (type) {
      case TextViewType.t10:
        value = textStyles.t10;
        break;
      case TextViewType.t9:
        value = textStyles.t9;
        break;
      case TextViewType.t8:
        value = textStyles.t8;
        break;
      case TextViewType.t7:
        value = textStyles.t7;
        break;
      case TextViewType.t6:
        value = textStyles.t6;
        break;
      case TextViewType.t5:
        value = textStyles.t5;
        break;
      case TextViewType.t4:
        value = textStyles.t4;
        break;
      case TextViewType.t3:
        value = textStyles.t3;
        break;
      case TextViewType.t2:
        value = textStyles.t2;
        break;
      case TextViewType.t1:
        value = textStyles.t1;
        break;
    }
    return value;
  }

  /// 样式
  TextStyle get style {
    return styleFromType.merge(TextStyle(
      color: styles?.color ?? styleFromType.color ?? Colors.black,
      backgroundColor: styles?.backgroundColor ?? Colors.transparent,
      fontSize: styles?.fontSize ?? styleFromType.fontSize ?? 16,
      fontWeight: styles?.nativeFontWeight,
      fontStyle: styles?.nativeFontStyle,
      letterSpacing: styles?.letterSpacing,
      wordSpacing: styles?.wordSpacing,
      textBaseline: styles?.nativeTextBaseline,
      height: styles?.lineHeight,
      // foreground: foreground,
      // background: background,
      shadows: styles?.nativeShadowList,
      fontFeatures: styles?.nativeFontFeatureList,
      decoration: styles?.nativeTextDecoration,
      decorationColor: styles?.textDecorationColor,
      decorationStyle: styles?.nativeTextDecorationStyle,
      fontFamily: styles?.fontFamily,
      fontFamilyFallback: styles?.fontFamilyFallback,
      package: styles?.fontFamilyPackage,
    ));
  }

  /// 换行
  bool get wrap {
    bool value;
    switch (styles?.wrap) {
      case TextViewWrap.wrap:
        value = true;
        break;
      case TextViewWrap.nowrap:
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
    switch (styles?.overflow) {
      case TextViewOverflow.clip:
        value = TextOverflow.clip;
        break;
      case TextViewOverflow.fade:
        value = TextOverflow.fade;
        break;
      case TextViewOverflow.ellipsis:
        value = TextOverflow.ellipsis;
        break;
      case TextViewOverflow.visible:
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
        strutStyle: styles?.strutStyle,
        textAlign: styles!.nativeTextAlign,
        textDirection: styles?.nativeTextDirection,
        locale: locale,
        softWrap: wrap,
        overflow: overflow,
        textScaleFactor: styles!.scaleFactor,
        maxLines: styles?.maxLines,
        // String semanticsLabel,
        textWidthBasis: styles!.nativeTextWidthBasis,
      );
    }
    final styledWidget = Styled.text(
      text!,
      style: style,
      strutStyle: styles?.strutStyle,
      textAlign: styles?.nativeTextAlign,
      textDirection: styles?.nativeTextDirection,
      locale: locale,
      softWrap: wrap,
      overflow: overflow,
      textScaleFactor: styles?.scaleFactor,
      maxLines: styles?.maxLines,
      // String semanticsLabel,
      textWidthBasis: styles?.nativeTextWidthBasis,
    );
    return styledWidget;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DiagnosticsProperty<String>('text', text));
    properties.add(DiagnosticsProperty<TextViewType>('type', type));
    properties.add(DiagnosticsProperty<TextViewStyles>('styles', styles));
    properties.add(DiagnosticsProperty<Locale>('locale', locale));
    properties.add(DiagnosticsProperty<List<InlineSpan>>('children', children));
  }
}
