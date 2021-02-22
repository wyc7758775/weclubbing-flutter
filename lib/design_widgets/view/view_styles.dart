import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/stylesheet/layout_types.dart';
import 'package:weclubbing/design_widgets/stylesheet/layout_styles.dart';
import 'package:weclubbing/design_widgets/stylesheet/shadow_styles.dart';

/// 容器视图样式
class ViewStyles with Diagnosticable {
  ///
  final StylesheetLayoutStyles layout;

  ///
  final ShadowStyles shadow;

  ///
  // final StylesheetBackfaceVisibility backfaceVisibility;

  ///
  final Color backgroundColor;

  ///
  final Color borderBottomColor;

  ///
  final double borderBottomLeftRadius;

  ///
  final double borderBottomRightRadius;

  ///
  final Color borderColor;

  ///
  final Color borderLeftColor;

  ///
  final double borderRadius;

  ///
  final Color borderRightColor;

  ///
  final StylesheetBorderStyle borderStyle;

  ///
  final Color borderTopColor;

  ///
  final double borderTopLeftRadius;

  ///
  final double borderTopRightRadius;

  ///
  final double opacity;

  ///
  final double elevation;

  ///
  ViewStyles({
    this.layout,
    this.shadow,
    this.backgroundColor,
    this.borderBottomColor,
    this.borderBottomLeftRadius,
    this.borderBottomRightRadius,
    this.borderColor,
    this.borderLeftColor,
    this.borderRadius,
    this.borderRightColor,
    this.borderStyle,
    this.borderTopColor,
    this.borderTopLeftRadius,
    this.borderTopRightRadius,
    this.opacity,
    this.elevation,
  });

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..defaultDiagnosticsTreeStyle = DiagnosticsTreeStyle.whitespace
      ..emptyBodyDescription = '<no decorations specified>';

    properties.add(DiagnosticsProperty<StylesheetLayoutStyles>("layout", layout));
    properties.add(DiagnosticsProperty<ShadowStyles>("shadow", shadow));
    // properties.add(DiagnosticsProperty<StylesheetBackfaceVisibility>(
    //     "backfaceVisibility", backfaceVisibility));
    properties
        .add(DiagnosticsProperty<Color>("backgroundColor", backgroundColor));
    properties.add(
        DiagnosticsProperty<Color>("borderBottomColor", borderBottomColor));
    properties.add(DiagnosticsProperty<double>(
        "borderBottomLeftRadius", borderBottomLeftRadius));
    properties.add(DiagnosticsProperty<double>(
        "borderBottomRightRadius", borderBottomRightRadius));
    properties.add(DiagnosticsProperty<Color>("borderColor", borderColor));
    properties
        .add(DiagnosticsProperty<Color>("borderLeftColor", borderLeftColor));
    properties.add(DiagnosticsProperty<double>("borderRadius", borderRadius));
    properties
        .add(DiagnosticsProperty<Color>("borderRightColor", borderRightColor));
    properties.add(
        DiagnosticsProperty<StylesheetBorderStyle>("borderStyle", borderStyle));
    properties
        .add(DiagnosticsProperty<Color>("borderTopColor", borderTopColor));
    properties.add(DiagnosticsProperty<double>(
        "borderTopLeftRadius", borderTopLeftRadius));
    properties.add(DiagnosticsProperty<double>(
        "borderTopRightRadius", borderTopRightRadius));
    properties.add(DiagnosticsProperty<double>("opacity", opacity));
    properties.add(DiagnosticsProperty<double>("elevation", elevation));
  }
}
