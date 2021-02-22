import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// 阴影样式
class ShadowStyles with Diagnosticable {
  ///
  final Color shadowColor;

  ///
  final Offset shadowOffset;

  ///
  final double blurRadius;

  ///
  ShadowStyles({
    this.shadowColor,
    this.shadowOffset,
    this.blurRadius,
  });

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..defaultDiagnosticsTreeStyle = DiagnosticsTreeStyle.whitespace
      ..emptyBodyDescription = '<no decorations specified>';

    properties.add(DiagnosticsProperty<Color>("shadowColor", shadowColor));
    properties.add(DiagnosticsProperty<Offset>("shadowOffset", shadowOffset));
    properties.add(DiagnosticsProperty<double>("blurRadius", blurRadius));
  }
}
