import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/text_view/text_view_styles_types.dart';

/// 文字视图样式
class TextViewStyles with Diagnosticable {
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
  final TextViewFontStyle? fontStyle;

  ///
  final List<TextViewFontVariant>? fontVariant;

  ///
  final TextViewFontWeight? fontWeight;

  ///
  final double letterSpacing;

  ///
  final double wordSpacing;

  ///
  final TextViewBaseLine baseline;

  ///
  final double? lineHeight;

  ///
  final TextViewTextAlign textAlign;

  ///
  final TextViewDecorationLine textDecorationLine;

  ///
  final TextViewDecorationStyle textDecorationStyle;

  ///
  final Color textDecorationColor;

  ///
  final TextViewTextDirection textDirection;

  ///
  final TextViewTextWidthBasis textWidthBasis;

  ///
  final TextViewWrap wrap;

  ///
  final TextViewOverflow overflow;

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

  ///
  TextViewStyles({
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
    this.baseline = TextViewBaseLine.alphabetic,
    this.lineHeight,
    this.textAlign = TextViewTextAlign.auto,
    this.textDecorationLine = TextViewDecorationLine.none,
    this.textDecorationStyle = TextViewDecorationStyle.solid,
    this.textDecorationColor = Colors.black,
    this.textDirection = TextViewTextDirection.auto,
    this.textWidthBasis = TextViewTextWidthBasis.parent,
    this.wrap = TextViewWrap.wrap,
    this.overflow = TextViewOverflow.visible,
    this.scaleFactor = 1,
    this.maxLines,
    this.shadow,
    this.shadows,
    this.strutStyle,
  });

  /// fontStyle
  FontStyle get nativeFontStyle {
    FontStyle value;
    switch (fontStyle) {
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
  TextBaseline get nativeTextBaseline {
    TextBaseline value;
    switch (baseline) {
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
  List<ui.FontFeature> get nativeFontFeatureList {
    final List<ui.FontFeature> value = [];
    if (fontVariant != null && fontVariant!.isNotEmpty) {
      for (final fv in fontVariant!) {
        switch (fv) {
          case TextViewFontVariant.smallCaps:
            value.add(const ui.FontFeature.enable('smcp'));
            break;
          case TextViewFontVariant.oldstyleNums:
            value.add(const ui.FontFeature.oldstyleFigures());
            break;
          case TextViewFontVariant.liningNums:
            value.add(const ui.FontFeature.enable('lnum'));
            break;
          case TextViewFontVariant.tabularNums:
            value.add(const ui.FontFeature.tabularFigures());
            break;
          case TextViewFontVariant.proportionalNums:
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
  TextAlign get nativeTextAlign {
    TextAlign value;
    switch (textAlign) {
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
  TextDecoration get nativeTextDecoration {
    TextDecoration value;
    switch (textDecorationLine) {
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
  TextDecorationStyle get nativeTextDecorationStyle {
    TextDecorationStyle value;
    switch (textDecorationStyle) {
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
      case TextViewTextWidthBasis.parent:
        value = TextWidthBasis.parent;
        break;
      case TextViewTextWidthBasis.longestLine:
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

  ///
  TextViewStyles copyWith({
    Color? color,
    Color? backgroundColor,
    String? fontFamily,
    List<String>? fontFamilyFallback,
    String? fontFamilyPackage,
    double? fontSize,
    TextViewFontStyle? fontStyle,
    List<TextViewFontVariant>? fontVariant,
    TextViewFontWeight? fontWeight,
    double? letterSpacing,
    double? wordSpacing,
    TextViewBaseLine? baseline,
    double? lineHeight,
    TextViewTextAlign? textAlign,
    TextViewDecorationLine? textDecorationLine,
    TextViewDecorationStyle? textDecorationStyle,
    Color? textDecorationColor,
    TextViewTextDirection? textDirection,
    TextViewTextWidthBasis? textWidthBasis,
    TextViewWrap? wrap,
    TextViewOverflow? overflow,
    double? scaleFactor,
    int? maxLines,
    ui.Shadow? shadow,
    List<ui.Shadow>? shadows,
    StrutStyle? strutStyle,
  }) {
    return TextViewStyles(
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
  TextViewStyles merge(TextViewStyles? other) {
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
        .add(DiagnosticsProperty<TextViewFontStyle>("fontStyle", fontStyle));
    properties.add(DiagnosticsProperty<List<TextViewFontVariant>>(
        "fontVariant", fontVariant));
    properties
        .add(DiagnosticsProperty<TextViewFontWeight>("fontWeight", fontWeight));
    properties.add(DiagnosticsProperty<double>("letterSpacing", letterSpacing));
    properties.add(DiagnosticsProperty<double>("wordSpacing", wordSpacing));
    properties.add(DiagnosticsProperty<TextViewBaseLine>("baseline", baseline));
    properties.add(DiagnosticsProperty<double>("lineHeight", lineHeight));
    properties
        .add(DiagnosticsProperty<TextViewTextAlign>("textAlign", textAlign));
    properties.add(DiagnosticsProperty<TextViewDecorationLine>(
        "textDecorationLine", textDecorationLine));
    properties.add(DiagnosticsProperty<TextViewDecorationStyle>(
        "textDecorationStyle", textDecorationStyle));
    properties.add(
        DiagnosticsProperty<Color>("textDecorationColor", textDecorationColor));
    properties.add(DiagnosticsProperty<TextViewTextDirection>(
        "textDirection", textDirection));
    properties.add(DiagnosticsProperty<TextViewTextWidthBasis>(
        "textWidthBasis", textWidthBasis));
    properties.add(DiagnosticsProperty<TextViewWrap>("wrap", wrap));
    properties.add(DiagnosticsProperty<TextViewOverflow>("overflow", overflow));
    properties.add(DiagnosticsProperty<double>("scaleFactor", scaleFactor));
    properties.add(DiagnosticsProperty<int>("maxLines", maxLines));
    properties.add(DiagnosticsProperty<ui.Shadow>("shadow", shadow));
    properties.add(DiagnosticsProperty<List<ui.Shadow>>("shadows", shadows));
    properties.add(DiagnosticsProperty<StrutStyle>("strutStyle", strutStyle));
  }
}
