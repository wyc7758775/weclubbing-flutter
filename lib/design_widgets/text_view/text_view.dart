import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';

import 'package:weclubbing/design_widgets/text_view/text_view_types.dart';
import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';

/// 视图
class TextView extends GetView<ThemeController> {
  /// 文字字符
  final String text;

  /// t10-1
  final TextViewType type;

  /// 动画
  final bool animate;

  /// 样式
  final TextViewStyles styles;

  ///
  final Locale locale;

  /// 文字组件
  // final List<Widget> children;

  /// 构造
  const TextView({
    Key key,
    this.text,
    this.type = TextViewType.t5,
    this.animate = false,
    this.styles,
    this.locale,
    // this.children,
  }) : super(key: key);

  /// 样式
  // TextStyle get style {
  //   return TextStyle();
  // }

  /// fontStyle
  FontStyle get fontStyle {
    FontStyle value;
    switch (styles?.fontStyle) {
      case TextViewFontStyle.normal:
        value = FontStyle.normal;
        break;
      case TextViewFontStyle.italic:
        value = FontStyle.italic;
        break;
      default:
        value = FontStyle.normal;
    }
    return value;
  }

  /// textBaseline
  TextBaseline get textBaseline {
    TextBaseline value;
    switch (styles?.baseline) {
      case TextViewBaseLine.alphabetic:
        value = TextBaseline.alphabetic;
        break;
      case TextViewBaseLine.ideographic:
        value = TextBaseline.ideographic;
        break;
      default:
        value = TextBaseline.alphabetic;
    }
    return value;
  }

  /// fontVariant
  List<FontFeature> get fontVariant {
    final List<FontFeature> value = [];
    if (styles?.fontVariant != null && styles.fontVariant.isNotEmpty) {
      for (final fv in styles?.fontVariant) {
        switch (fv) {
          case TextViewFontVariant.smallCaps:
            value.add(const FontFeature.enable('smcp'));
            break;
          case TextViewFontVariant.oldstyleNums:
            value.add(const FontFeature.oldstyleFigures());
            break;
          case TextViewFontVariant.liningNums:
            value.add(const FontFeature.enable('lnum'));
            break;
          case TextViewFontVariant.tabularNums:
            value.add(const FontFeature.tabularFigures());
            break;
          case TextViewFontVariant.proportionalNums:
            value.add(const FontFeature.proportionalFigures());
            break;
        }
      }
    }
    return value;
  }

  /// fontWeight
  FontWeight get fontWeight {
    FontWeight value;
    switch (styles?.fontWeight) {
      case TextViewFontWeight.normal:
        value = FontWeight.normal;
        break;
      case TextViewFontWeight.bold:
        value = FontWeight.bold;
        break;
      case TextViewFontWeight.fw100:
        value = FontWeight.w100;
        break;
      case TextViewFontWeight.fw200:
        value = FontWeight.w200;
        break;
      case TextViewFontWeight.fw300:
        value = FontWeight.w300;
        break;
      case TextViewFontWeight.fw400:
        value = FontWeight.w400;
        break;
      case TextViewFontWeight.fw500:
        value = FontWeight.w500;
        break;
      case TextViewFontWeight.fw600:
        value = FontWeight.w600;
        break;
      case TextViewFontWeight.fw700:
        value = FontWeight.w700;
        break;
      case TextViewFontWeight.fw800:
        value = FontWeight.w800;
        break;
      case TextViewFontWeight.fw900:
        value = FontWeight.w900;
        break;
      default:
        value = FontWeight.normal;
        break;
    }
    return value;
  }

  /// textAlign
  TextAlign get textAlign {
    TextAlign value;
    switch (styles?.textAlign) {
      case TextViewTextAlign.auto:
        value = TextAlign.left;
        break;
      case TextViewTextAlign.left:
        value = TextAlign.left;
        break;
      case TextViewTextAlign.right:
        value = TextAlign.right;
        break;
      case TextViewTextAlign.center:
        value = TextAlign.center;
        break;
      case TextViewTextAlign.justify:
        value = TextAlign.justify;
        break;
      default:
        value = TextAlign.left;
    }
    return value;
  }

  /// textDecorationLine
  TextDecoration get textDecorationLine {
    TextDecoration value;
    switch (styles?.textDecorationLine) {
      case TextViewDecorationLine.none:
        value = TextDecoration.none;
        break;
      case TextViewDecorationLine.underline:
        value = TextDecoration.underline;
        break;
      case TextViewDecorationLine.lineThrough:
        value = TextDecoration.lineThrough;
        break;
      case TextViewDecorationLine.underlineLineThrough:
        value = TextDecoration.overline;
        break;
      default:
        value = TextDecoration.none;
    }
    return value;
  }

  /// textDecorationStyle
  TextDecorationStyle get textDecorationStyle {
    TextDecorationStyle value;
    switch (styles?.textDecorationStyle) {
      case TextViewDecorationStyle.solid:
        value = TextDecorationStyle.solid;
        break;
      case TextViewDecorationStyle.double:
        value = TextDecorationStyle.double;
        break;
      case TextViewDecorationStyle.dotted:
        value = TextDecorationStyle.dotted;
        break;
      case TextViewDecorationStyle.dashed:
        value = TextDecorationStyle.dashed;
        break;
      case TextViewDecorationStyle.wavy:
        value = TextDecorationStyle.wavy;
        break;
      default:
        value = TextDecorationStyle.solid;
    }
    return value;
  }

  /// writingDirection
  TextDirection get writingDirection {
    TextDirection value;
    switch (styles?.writingDirection) {
      case TextViewWritingDirection.auto:
        value = TextDirection.ltr;
        break;
      case TextViewWritingDirection.ltr:
        value = TextDirection.ltr;
        break;
      case TextViewWritingDirection.rtl:
        value = TextDirection.rtl;
        break;
      default:
        value = TextDirection.ltr;
    }
    return value;
  }

  /// 样式
  TextStyle get styleFromType {
    TextStyle value;
    final textStyles =
        controller.themeModel.value.customTheme.themeConfig.textStyles;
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
      color: styles?.color ?? styleFromType?.color ?? Colors.black,
      backgroundColor: styles?.backgroundColor ?? Colors.transparent,
      fontSize: styles?.fontSize ?? styleFromType?.fontSize ?? 16,
      fontWeight: fontWeight ?? styleFromType?.fontWeight ?? FontWeight.normal,
      fontStyle: fontStyle,
      letterSpacing: styles?.letterSpacing,
      wordSpacing: styles?.wordSpacing,
      textBaseline: textBaseline,
      height: styles?.lineHeight,
      // foreground: foreground,
      // background: background,
      // shadows: shadows,
      fontFeatures: fontVariant,
      decoration: textDecorationLine,
      decorationColor: styles?.textDecorationColor,
      decorationStyle: textDecorationStyle,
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

  /// 渲染
  Widget renderTextView() {
    final styledWidget = Styled.text(
      text,
      style: style,
      // StrutStyle strutStyle,
      textAlign: textAlign,
      textDirection: writingDirection,
      locale: locale,
      softWrap: wrap,
      overflow: overflow,
      textScaleFactor: styles?.scaleFactor,
      maxLines: styles?.maxLines,
      // String semanticsLabel,
      // TextWidthBasis textWidthBasis,
      animate: animate,
    );

    return styledWidget;
  }

  /// 构建
  @override
  Widget build(BuildContext context) {
    return renderTextView();
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DiagnosticsProperty<String>('text', text));
    properties.add(DiagnosticsProperty<TextViewType>('type', type));
    properties.add(DiagnosticsProperty<bool>('animate', animate));
    properties.add(DiagnosticsProperty<TextViewStyles>('styles', styles));
    properties.add(DiagnosticsProperty<Locale>('locale', locale));
    // properties.add(DiagnosticsProperty<List<Widget>>('children', children));
  }
}
