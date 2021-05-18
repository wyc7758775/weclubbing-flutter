import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/text_view/text_view_styles_types.dart';

/// 文字视图样式
class DSTextViewStyles with Diagnosticable {
  ///
  const DSTextViewStyles({
    this.color,
    this.backgroundColor,
    this.fontFamily,
    this.fontFamilyFallback,
    this.fontFamilyPackage,
    this.fontSize,
    this.fontStyle,
    this.fontVariant,
    this.fontWeight,
    this.letterSpacing = 0,
    this.wordSpacing = 0,
    this.baseline = DSTextViewBaseLine.alphabetic,
    this.lineHeight,
    this.textAlign = DSTextViewTextAlign.auto,
    this.textDecorationLine = DSTextViewDecorationLine.none,
    this.textDecorationStyle = DSTextViewDecorationStyle.solid,
    this.textDecorationColor = Colors.black,
    this.textDirection = TextViewTextDirection.auto,
    this.textWidthBasis = DSTextViewTextWidthBasis.parent,
    this.wrap = DSTextViewWrap.wrap,
    this.overflow = DSTextViewOverflow.visible,
    this.scaleFactor = 1,
    this.maxLines,
    this.shadow,
    this.shadows,
    this.strutStyle,
  });

  ///
  final Color? color;

  ///
  final Color? backgroundColor;

  ///
  final String? fontFamily;

  ///
  final List<String>? fontFamilyFallback;

  ///
  final String? fontFamilyPackage;

  ///
  final double? fontSize;

  ///
  final DSTextViewFontStyle? fontStyle;

  ///
  final List<DSTextViewFontVariant>? fontVariant;

  ///
  final DSTextViewFontWeight? fontWeight;

  ///
  final double letterSpacing;

  ///
  final double wordSpacing;

  ///
  final DSTextViewBaseLine baseline;

  ///
  final double? lineHeight;

  ///
  final DSTextViewTextAlign textAlign;

  ///
  final DSTextViewDecorationLine textDecorationLine;

  ///
  final DSTextViewDecorationStyle textDecorationStyle;

  ///
  final Color textDecorationColor;

  ///
  final TextViewTextDirection textDirection;

  ///
  final DSTextViewTextWidthBasis textWidthBasis;

  ///
  final DSTextViewWrap wrap;

  ///
  final DSTextViewOverflow overflow;

  ///
  final double scaleFactor;

  ///
  final int? maxLines;

  ///
  final ui.Shadow? shadow;

  ///
  final List<ui.Shadow>? shadows;

  ///
  final StrutStyle? strutStyle;

  /// fontStyle
  FontStyle get nativeFontStyle {
    FontStyle value;
    switch (fontStyle) {
      case DSTextViewFontStyle.normal:
        value = FontStyle.normal;
        break;
      case DSTextViewFontStyle.italic:
        value = FontStyle.italic;
        break;
      default:
        value = FontStyle.normal;
    }
    return value;
  }

  /// textBaseline
  TextBaseline get nativeTextBaseline {
    TextBaseline value;
    switch (baseline) {
      case DSTextViewBaseLine.alphabetic:
        value = TextBaseline.alphabetic;
        break;
      case DSTextViewBaseLine.ideographic:
        value = TextBaseline.ideographic;
        break;
      default:
        value = TextBaseline.alphabetic;
    }
    return value;
  }

  /// fontVariant
  List<ui.FontFeature> get nativeFontFeatureList {
    final List<ui.FontFeature> value = [];
    if (fontVariant != null && fontVariant!.isNotEmpty) {
      for (final fv in fontVariant!) {
        switch (fv) {
          case DSTextViewFontVariant.smallCaps:
            value.add(const ui.FontFeature.enable('smcp'));
            break;
          case DSTextViewFontVariant.oldstyleNums:
            value.add(const ui.FontFeature.oldstyleFigures());
            break;
          case DSTextViewFontVariant.liningNums:
            value.add(const ui.FontFeature.enable('lnum'));
            break;
          case DSTextViewFontVariant.tabularNums:
            value.add(const ui.FontFeature.tabularFigures());
            break;
          case DSTextViewFontVariant.proportionalNums:
            value.add(const ui.FontFeature.proportionalFigures());
            break;
        }
      }
    }
    return value;
  }

  /// fontWeight
  FontWeight get nativeFontWeight {
    FontWeight value;
    switch (fontWeight) {
      case DSTextViewFontWeight.normal:
        value = FontWeight.normal;
        break;
      case DSTextViewFontWeight.bold:
        value = FontWeight.bold;
        break;
      case DSTextViewFontWeight.fw100:
        value = FontWeight.w100;
        break;
      case DSTextViewFontWeight.fw200:
        value = FontWeight.w200;
        break;
      case DSTextViewFontWeight.fw300:
        value = FontWeight.w300;
        break;
      case DSTextViewFontWeight.fw400:
        value = FontWeight.w400;
        break;
      case DSTextViewFontWeight.fw500:
        value = FontWeight.w500;
        break;
      case DSTextViewFontWeight.fw600:
        value = FontWeight.w600;
        break;
      case DSTextViewFontWeight.fw700:
        value = FontWeight.w700;
        break;
      case DSTextViewFontWeight.fw800:
        value = FontWeight.w800;
        break;
      case DSTextViewFontWeight.fw900:
        value = FontWeight.w900;
        break;
      default:
        value = FontWeight.normal;
        break;
    }
    return value;
  }

  /// textAlign
  TextAlign get nativeTextAlign {
    TextAlign value;
    switch (textAlign) {
      case DSTextViewTextAlign.auto:
        value = TextAlign.left;
        break;
      case DSTextViewTextAlign.left:
        value = TextAlign.left;
        break;
      case DSTextViewTextAlign.right:
        value = TextAlign.right;
        break;
      case DSTextViewTextAlign.center:
        value = TextAlign.center;
        break;
      case DSTextViewTextAlign.justify:
        value = TextAlign.justify;
        break;
      default:
        value = TextAlign.left;
    }
    return value;
  }

  /// textDecorationLine
  TextDecoration get nativeTextDecoration {
    TextDecoration value;
    switch (textDecorationLine) {
      case DSTextViewDecorationLine.none:
        value = TextDecoration.none;
        break;
      case DSTextViewDecorationLine.underline:
        value = TextDecoration.underline;
        break;
      case DSTextViewDecorationLine.lineThrough:
        value = TextDecoration.lineThrough;
        break;
      case DSTextViewDecorationLine.underlineLineThrough:
        value = TextDecoration.overline;
        break;
      default:
        value = TextDecoration.none;
    }
    return value;
  }

  /// textDecorationStyle
  TextDecorationStyle get nativeTextDecorationStyle {
    TextDecorationStyle value;
    switch (textDecorationStyle) {
      case DSTextViewDecorationStyle.solid:
        value = TextDecorationStyle.solid;
        break;
      case DSTextViewDecorationStyle.double:
        value = TextDecorationStyle.double;
        break;
      case DSTextViewDecorationStyle.dotted:
        value = TextDecorationStyle.dotted;
        break;
      case DSTextViewDecorationStyle.dashed:
        value = TextDecorationStyle.dashed;
        break;
      case DSTextViewDecorationStyle.wavy:
        value = TextDecorationStyle.wavy;
        break;
      default:
        value = TextDecorationStyle.solid;
    }
    return value;
  }

  /// textDirection
  TextDirection get nativeTextDirection {
    TextDirection value;
    switch (textDirection) {
      case TextViewTextDirection.auto:
        value = TextDirection.ltr;
        break;
      case TextViewTextDirection.ltr:
        value = TextDirection.ltr;
        break;
      case TextViewTextDirection.rtl:
        value = TextDirection.rtl;
        break;
      default:
        value = TextDirection.ltr;
    }
    return value;
  }

  /// textWidthBasis
  TextWidthBasis get nativeTextWidthBasis {
    TextWidthBasis value;
    switch (textWidthBasis) {
      case DSTextViewTextWidthBasis.parent:
        value = TextWidthBasis.parent;
        break;
      case DSTextViewTextWidthBasis.longestLine:
        value = TextWidthBasis.longestLine;
        break;
      default:
        value = TextWidthBasis.parent;
    }
    return value;
  }

  /// 阴影
  List<ui.Shadow>? get nativeShadowList {
    if (shadows != null && shadows!.isNotEmpty) {
      return shadows;
    }
    if (shadow != null) {
      return [shadow!];
    }
    return null;
  }

  /// 换行
  bool get softWrap {
    bool value;
    switch (wrap) {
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
  TextOverflow get nativeOverflow {
    TextOverflow value;
    switch (overflow) {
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

  /// 样式
  TextStyle get nativeTextStyle {
    return TextStyle(
      color: color,
      backgroundColor: backgroundColor,
      fontSize: fontSize,
      fontWeight: nativeFontWeight,
      fontStyle: nativeFontStyle,
      letterSpacing: letterSpacing,
      wordSpacing: wordSpacing,
      textBaseline: nativeTextBaseline,
      height: lineHeight,
      // foreground: foreground,
      // background: background,
      shadows: nativeShadowList,
      fontFeatures: nativeFontFeatureList,
      decoration: nativeTextDecoration,
      decorationColor: textDecorationColor,
      decorationStyle: nativeTextDecorationStyle,
      fontFamily: fontFamily,
      fontFamilyFallback: fontFamilyFallback,
      package: fontFamilyPackage,
    );
  }

  ///
  DSTextViewStyles copyWith({
    Color? color,
    Color? backgroundColor,
    String? fontFamily,
    List<String>? fontFamilyFallback,
    String? fontFamilyPackage,
    double? fontSize,
    DSTextViewFontStyle? fontStyle,
    List<DSTextViewFontVariant>? fontVariant,
    DSTextViewFontWeight? fontWeight,
    double? letterSpacing,
    double? wordSpacing,
    DSTextViewBaseLine? baseline,
    double? lineHeight,
    DSTextViewTextAlign? textAlign,
    DSTextViewDecorationLine? textDecorationLine,
    DSTextViewDecorationStyle? textDecorationStyle,
    Color? textDecorationColor,
    TextViewTextDirection? textDirection,
    DSTextViewTextWidthBasis? textWidthBasis,
    DSTextViewWrap? wrap,
    DSTextViewOverflow? overflow,
    double? scaleFactor,
    int? maxLines,
    ui.Shadow? shadow,
    List<ui.Shadow>? shadows,
    StrutStyle? strutStyle,
  }) {
    return DSTextViewStyles(
      color: color ?? this.color,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      fontFamily: fontFamily ?? this.fontFamily,
      fontFamilyFallback: fontFamilyFallback ?? this.fontFamilyFallback,
      fontFamilyPackage: fontFamilyPackage ?? this.fontFamilyPackage,
      fontSize: fontSize ?? this.fontSize,
      fontStyle: fontStyle ?? this.fontStyle,
      fontVariant: fontVariant ?? this.fontVariant,
      fontWeight: fontWeight ?? this.fontWeight,
      letterSpacing: letterSpacing ?? this.letterSpacing,
      wordSpacing: wordSpacing ?? this.wordSpacing,
      baseline: baseline ?? this.baseline,
      lineHeight: lineHeight ?? this.lineHeight,
      textAlign: textAlign ?? this.textAlign,
      textDecorationLine: textDecorationLine ?? this.textDecorationLine,
      textDecorationStyle: textDecorationStyle ?? this.textDecorationStyle,
      textDecorationColor: textDecorationColor ?? this.textDecorationColor,
      textDirection: textDirection ?? this.textDirection,
      textWidthBasis: textWidthBasis ?? this.textWidthBasis,
      wrap: wrap ?? this.wrap,
      overflow: overflow ?? this.overflow,
      scaleFactor: scaleFactor ?? this.scaleFactor,
      maxLines: maxLines ?? this.maxLines,
      shadow: shadow ?? this.shadow,
      shadows: shadows ?? this.shadows,
      strutStyle: strutStyle ?? this.strutStyle,
    );
  }

  ///
  DSTextViewStyles merge(DSTextViewStyles? other) {
    return copyWith(
      color: other?.color,
      backgroundColor: other?.backgroundColor,
      fontFamily: other?.fontFamily,
      fontFamilyFallback: other?.fontFamilyFallback,
      fontFamilyPackage: other?.fontFamilyPackage,
      fontSize: other?.fontSize,
      fontStyle: other?.fontStyle,
      fontVariant: other?.fontVariant,
      fontWeight: other?.fontWeight,
      letterSpacing: other?.letterSpacing,
      wordSpacing: other?.wordSpacing,
      baseline: other?.baseline,
      lineHeight: other?.lineHeight,
      textAlign: other?.textAlign,
      textDecorationLine: other?.textDecorationLine,
      textDecorationStyle: other?.textDecorationStyle,
      textDecorationColor: other?.textDecorationColor,
      textDirection: other?.textDirection,
      textWidthBasis: other?.textWidthBasis,
      wrap: other?.wrap,
      overflow: other?.overflow,
      scaleFactor: other?.scaleFactor,
      maxLines: other?.maxLines,
      shadow: other?.shadow,
      shadows: other?.shadows,
      strutStyle: other?.strutStyle,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..defaultDiagnosticsTreeStyle = DiagnosticsTreeStyle.whitespace
      ..emptyBodyDescription = '<no decorations specified>';

    properties.add(DiagnosticsProperty<Color>("color", color));
    properties
        .add(DiagnosticsProperty<Color>("backgroundColor", backgroundColor));
    properties.add(DiagnosticsProperty<String>("fontFamily", fontFamily));
    properties.add(DiagnosticsProperty<List<String>>(
        "fontFamilyFallback", fontFamilyFallback));
    properties.add(
        DiagnosticsProperty<String>("fontFamilyPackage", fontFamilyPackage));
    properties.add(DiagnosticsProperty<double>("fontSize", fontSize));
    properties
        .add(DiagnosticsProperty<DSTextViewFontStyle>("fontStyle", fontStyle));
    properties.add(DiagnosticsProperty<List<DSTextViewFontVariant>>(
        "fontVariant", fontVariant));
    properties.add(
        DiagnosticsProperty<DSTextViewFontWeight>("fontWeight", fontWeight));
    properties.add(DiagnosticsProperty<double>("letterSpacing", letterSpacing));
    properties.add(DiagnosticsProperty<double>("wordSpacing", wordSpacing));
    properties
        .add(DiagnosticsProperty<DSTextViewBaseLine>("baseline", baseline));
    properties.add(DiagnosticsProperty<double>("lineHeight", lineHeight));
    properties
        .add(DiagnosticsProperty<DSTextViewTextAlign>("textAlign", textAlign));
    properties.add(DiagnosticsProperty<DSTextViewDecorationLine>(
        "textDecorationLine", textDecorationLine));
    properties.add(DiagnosticsProperty<DSTextViewDecorationStyle>(
        "textDecorationStyle", textDecorationStyle));
    properties.add(
        DiagnosticsProperty<Color>("textDecorationColor", textDecorationColor));
    properties.add(DiagnosticsProperty<TextViewTextDirection>(
        "textDirection", textDirection));
    properties.add(DiagnosticsProperty<DSTextViewTextWidthBasis>(
        "textWidthBasis", textWidthBasis));
    properties.add(DiagnosticsProperty<DSTextViewWrap>("wrap", wrap));
    properties
        .add(DiagnosticsProperty<DSTextViewOverflow>("overflow", overflow));
    properties.add(DiagnosticsProperty<double>("scaleFactor", scaleFactor));
    properties.add(DiagnosticsProperty<int>("maxLines", maxLines));
    properties.add(DiagnosticsProperty<ui.Shadow>("shadow", shadow));
    properties.add(DiagnosticsProperty<List<ui.Shadow>>("shadows", shadows));
    properties.add(DiagnosticsProperty<StrutStyle>("strutStyle", strutStyle));
  }
}
