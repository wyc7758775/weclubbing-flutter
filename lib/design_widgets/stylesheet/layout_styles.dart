import 'package:flutter/foundation.dart';

import 'package:weclubbing/design_widgets/stylesheet/layout_types.dart';

/// 布局样式
class StylesheetLayoutStyles with Diagnosticable {
  ///
  // final StylesheetAlignContent alignContent;

  ///
  final StylesheetAlignItems alignItems;

  ///
  // final StylesheetAlignSelf alignSelf;

  ///
  // final double aspectRatio;

  ///
  final double borderBottomWidth;

  ///
  final double borderLeftWidth;

  ///
  final double borderRightWidth;

  ///
  final double borderTopWidth;

  ///
  final double borderWidth;

  ///
  final double bottom;

  ///
  final StylesheetDisplay display;

  ///
  final int flex;

  ///
  // final double flexBasis

  ///
  final StylesheetFlexDirection flexDirection;

  ///
  // final double flexGrow

  ///
  // final double flexShrink

  ///
  final StylesheetFlexWrap flexWrap;

  ///
  final double height;

  ///
  final StylesheetJustifyContent justifyContent;

  ///
  final double left;

  ///
  final double margin;

  ///
  final double marginBottom;

  ///
  final double marginHorizontal;

  ///
  final double marginLeft;

  ///
  final double marginRight;

  ///
  final double marginTop;

  ///
  final double marginVertical;

  ///
  final double maxHeight;

  ///
  final double maxWidth;

  ///
  final double minHeight;

  ///
  final double minWidth;

  ///
  final StylesheetOverflow overflow;

  ///
  final double padding;

  ///
  final double paddingBottom;

  ///
  final double paddingHorizontal;

  ///
  final double paddingLeft;

  ///
  final double paddingRight;

  ///
  final double paddingTop;

  ///
  final double paddingVertical;

  ///
  final StylesheetPosition position;

  ///
  final double right;

  ///
  final StylesheetTextDirection textDirection;

  ///
  final double top;

  ///
  final StylesheetVerticalDirection verticalDirection;

  ///
  final double width;

  ///
  final int zIndex;

  ///
  StylesheetLayoutStyles({
    this.alignItems,
    this.borderBottomWidth,
    this.borderLeftWidth,
    this.borderRightWidth,
    this.borderTopWidth,
    this.borderWidth,
    this.bottom,
    this.display = StylesheetDisplay.flex,
    this.flex,
    this.flexDirection,
    this.flexWrap = StylesheetFlexWrap.nowrap,
    this.height,
    this.justifyContent,
    this.left,
    this.margin,
    this.marginBottom,
    this.marginHorizontal,
    this.marginLeft,
    this.marginRight,
    this.marginTop,
    this.marginVertical,
    this.maxHeight,
    this.maxWidth,
    this.minHeight,
    this.minWidth,
    this.overflow = StylesheetOverflow.visible,
    this.padding,
    this.paddingBottom,
    this.paddingHorizontal,
    this.paddingLeft,
    this.paddingRight,
    this.paddingTop,
    this.paddingVertical,
    this.position = StylesheetPosition.relative,
    this.right,
    this.textDirection = StylesheetTextDirection.ltr,
    this.top,
    this.verticalDirection = StylesheetVerticalDirection.down,
    this.width,
    this.zIndex = 0,
  });

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..defaultDiagnosticsTreeStyle = DiagnosticsTreeStyle.whitespace
      ..emptyBodyDescription = '<no decorations specified>';

    // properties.add(DiagnosticsProperty<StylesheetAlignContent>(
    //     "alignContent", alignContent));
    properties.add(
        DiagnosticsProperty<StylesheetAlignItems>("alignItems", alignItems));
    // properties
    //     .add(DiagnosticsProperty<StylesheetAlignSelf>("alignSelf", alignSelf));
    // properties.add(DiagnosticsProperty<double>("aspectRatio", aspectRatio));
    properties.add(
        DiagnosticsProperty<double>("borderBottomWidth", borderBottomWidth));
    properties
        .add(DiagnosticsProperty<double>("borderLeftWidth", borderLeftWidth));
    properties
        .add(DiagnosticsProperty<double>("borderRightWidth", borderRightWidth));
    properties
        .add(DiagnosticsProperty<double>("borderTopWidth", borderTopWidth));
    properties.add(DiagnosticsProperty<double>("borderWidth", borderWidth));
    properties.add(DiagnosticsProperty<double>("bottom", bottom));
    properties.add(DiagnosticsProperty<StylesheetDisplay>("display", display));
    properties.add(DiagnosticsProperty<int>("flex", flex));
    // properties.add(DiagnosticsProperty<double>("flexBasis", flexBasis))
    properties.add(DiagnosticsProperty<StylesheetFlexDirection>(
        "flexDirection", flexDirection));
    // properties.add(DiagnosticsProperty<double>("flexGrow", flexGrow))
    // properties.add(DiagnosticsProperty<double>("flexShrink", flexShrink))
    properties
        .add(DiagnosticsProperty<StylesheetFlexWrap>("flexWrap", flexWrap));
    properties.add(DiagnosticsProperty<double>("height", height));
    properties.add(DiagnosticsProperty<StylesheetJustifyContent>(
        "justifyContent", justifyContent));
    properties.add(DiagnosticsProperty<double>("left", left));
    properties.add(DiagnosticsProperty<double>("margin", margin));
    properties.add(DiagnosticsProperty<double>("marginBottom", marginBottom));
    properties
        .add(DiagnosticsProperty<double>("marginHorizontal", marginHorizontal));
    properties.add(DiagnosticsProperty<double>("marginLeft", marginLeft));
    properties.add(DiagnosticsProperty<double>("marginRight", marginRight));
    properties.add(DiagnosticsProperty<double>("marginTop", marginTop));
    properties
        .add(DiagnosticsProperty<double>("marginVertical", marginVertical));
    properties.add(DiagnosticsProperty<double>("maxHeight", maxHeight));
    properties.add(DiagnosticsProperty<double>("maxWidth", maxWidth));
    properties.add(DiagnosticsProperty<double>("minHeight", minHeight));
    properties.add(DiagnosticsProperty<double>("minWidth", minWidth));
    properties
        .add(DiagnosticsProperty<StylesheetOverflow>("overflow", overflow));
    properties.add(DiagnosticsProperty<double>("padding", padding));
    properties.add(DiagnosticsProperty<double>("paddingBottom", paddingBottom));
    properties.add(
        DiagnosticsProperty<double>("paddingHorizontal", paddingHorizontal));
    properties.add(DiagnosticsProperty<double>("paddingLeft", paddingLeft));
    properties.add(DiagnosticsProperty<double>("paddingRight", paddingRight));
    properties.add(DiagnosticsProperty<double>("paddingTop", paddingTop));
    properties
        .add(DiagnosticsProperty<double>("paddingVertical", paddingVertical));
    properties
        .add(DiagnosticsProperty<StylesheetPosition>("position", position));
    properties.add(DiagnosticsProperty<double>("right", right));
    properties.add(DiagnosticsProperty<StylesheetTextDirection>(
        "textDirection", textDirection));
    properties.add(DiagnosticsProperty<double>("top", top));
    properties.add(DiagnosticsProperty<StylesheetVerticalDirection>(
        "verticalDirection", verticalDirection));
    properties.add(DiagnosticsProperty<double>("width", width));
    properties.add(DiagnosticsProperty<int>("zIndex", zIndex));
  }
}
