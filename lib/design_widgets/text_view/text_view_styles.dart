import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/text_view/text_view_styles_types.dart';

/// 文字视图样式
class TextViewStyles with Diagnosticable {
  ///
  final Color color;

  ///
  final Color backgroundColor;

  ///
  final String fontFamily;

  ///
  final List<String> fontFamilyFallback;

  ///
  final String fontFamilyPackage;

  ///
  final double fontSize;

  ///
  final TextViewFontStyle fontStyle;

  ///
  final List<TextViewFontVariant> fontVariant;

  ///
  final TextViewFontWeight fontWeight;

  ///
  final double letterSpacing;

  ///
  final double wordSpacing;

  ///
  final TextViewBaseLine baseline;

  ///
  final double lineHeight;

  ///
  final TextViewTextAlign textAlign;

  ///
  final TextViewDecorationLine textDecorationLine;

  ///
  final TextViewDecorationStyle textDecorationStyle;

  ///
  final Color textDecorationColor;

  // final Color textShadowColor;
  // textShadowOffset?: { width: number; height: number };
  // textShadowRadius?: number;
  // textTransform?: 'none' | 'capitalize' | 'uppercase' | 'lowercase';

  ///
  final TextViewWritingDirection writingDirection;

  ///
  final TextViewWrap wrap;

  ///
  final TextViewOverflow overflow;

  ///
  final double scaleFactor;

  ///
  final int maxLines;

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
    this.writingDirection = TextViewWritingDirection.auto,
    this.wrap = TextViewWrap.wrap,
    this.overflow = TextViewOverflow.visible,
    this.scaleFactor = 1,
    this.maxLines,
  });

  ///
  TextViewStyles copyWith({
    Color color,
    Color backgroundColor,
    String fontFamily,
    List<String> fontFamilyFallback,
    String fontFamilyPackage,
    double fontSize,
    TextViewFontStyle fontStyle,
    List<TextViewFontVariant> fontVariant,
    TextViewFontWeight fontWeight,
    double letterSpacing,
    double wordSpacing,
    TextViewBaseLine baseline,
    double lineHeight,
    TextViewTextAlign textAlign,
    TextViewDecorationLine textDecorationLine,
    TextViewDecorationStyle textDecorationStyle,
    Color textDecorationColor,

    // final Color textShadowColor;
    // textShadowOffset?: { width: number; height: number };
    // textShadowRadius?: number;
    // textTransform?: 'none' | 'capitalize' | 'uppercase' | 'lowercase';

    TextViewWritingDirection writingDirection,
    TextViewWrap wrap,
    TextViewOverflow overflow,
    double scaleFactor,
    int maxLines,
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
      writingDirection: writingDirection ?? this.writingDirection,
      wrap: wrap ?? this.wrap,
      overflow: overflow ?? this.overflow,
      scaleFactor: scaleFactor ?? this.scaleFactor,
      maxLines: maxLines ?? this.maxLines,
    );
  }

  ///
  TextViewStyles merge(TextViewStyles other) {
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
      writingDirection: other?.writingDirection,
      wrap: other?.wrap,
      overflow: other?.overflow,
      scaleFactor: other?.scaleFactor,
      maxLines: other?.maxLines,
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

    // final Color textShadowColor;
    // textShadowOffset?: { width: number; height: number };
    // textShadowRadius?: number;
    // textTransform?: 'none' | 'capitalize' | 'uppercase' | 'lowercase';

    properties.add(DiagnosticsProperty<TextViewWritingDirection>(
        "writingDirection", writingDirection));
    properties.add(DiagnosticsProperty<TextViewWrap>("wrap", wrap));
    properties.add(DiagnosticsProperty<TextViewOverflow>("overflow", overflow));
    properties.add(DiagnosticsProperty<double>("scaleFactor", scaleFactor));
    properties.add(DiagnosticsProperty<int>("maxLines", maxLines));
  }
}
