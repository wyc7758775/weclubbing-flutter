import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/view/view_styles_types.dart';

/// 容器视图样式
class ViewStyles with Diagnosticable {
  ///
  final ViewStylesAlignItems alignItems;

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
  final ViewStylesDisplay display;

  ///
  final int flex;

  ///
  final ViewStylesFlexDirection flexDirection;

  ///
  final ViewStylesFlexWrap flexWrap;

  ///
  final double height;

  ///
  final ViewStylesJustifyContent justifyContent;

  ///
  final ViewStylesJustifyContentSize justifyContentSize;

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
  final ViewStylesOverflow overflow;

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
  final ViewStylesPosition position;

  ///
  final double right;

  ///
  final ViewStylesTextDirection textDirection;

  ///
  final double top;

  ///
  final ViewStylesVerticalDirection verticalDirection;

  ///
  final double width;

  ///
  final int zIndex;

  ///
  final BoxShadow shadow;

  ///
  final List<BoxShadow> shadows;

  ///
  final Color backgroundColor;

  ///
  final Gradient backgroundGradient;

  ///
  final DecorationImage backgroundImage;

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
  final ViewStylesBorderStyle borderStyle;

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
    this.alignItems,
    this.borderBottomWidth,
    this.borderLeftWidth,
    this.borderRightWidth,
    this.borderTopWidth,
    this.borderWidth,
    this.bottom,
    this.display = ViewStylesDisplay.flex,
    this.flex,
    this.flexDirection,
    this.flexWrap = ViewStylesFlexWrap.nowrap,
    this.height,
    this.justifyContent,
    this.justifyContentSize,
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
    this.overflow = ViewStylesOverflow.visible,
    this.padding,
    this.paddingBottom,
    this.paddingHorizontal,
    this.paddingLeft,
    this.paddingRight,
    this.paddingTop,
    this.paddingVertical,
    this.position = ViewStylesPosition.relative,
    this.right,
    this.textDirection = ViewStylesTextDirection.ltr,
    this.top,
    this.verticalDirection = ViewStylesVerticalDirection.down,
    this.width,
    this.zIndex = 0,
    this.shadow,
    this.shadows,
    this.backgroundColor,
    this.backgroundGradient,
    this.backgroundImage,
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

  /// 判断double数值是否有效
  bool availableDouble(double value, {double lowerLimit}) {
    if (value != null) {
      if (lowerLimit != null) {
        return value > lowerLimit;
      }
      return true;
    }
    return false;
  }

  /// 内边距是否有效
  bool get isPaddingAvailable {
    return availableDouble(padding, lowerLimit: 0) ||
        availableDouble(paddingHorizontal, lowerLimit: 0) ||
        availableDouble(paddingVertical, lowerLimit: 0) ||
        availableDouble(paddingLeft, lowerLimit: 0) ||
        availableDouble(paddingRight, lowerLimit: 0) ||
        availableDouble(paddingTop, lowerLimit: 0) ||
        availableDouble(paddingBottom, lowerLimit: 0);
  }

  /// 内边距是否有效
  bool get isLayoutAvailable {
    return availableDouble(width, lowerLimit: 0) ||
        availableDouble(minWidth, lowerLimit: 0) ||
        availableDouble(height, lowerLimit: 0) ||
        availableDouble(minHeight, lowerLimit: 0);
  }

  /// 透明度是否有效
  bool get isOpacityAvailable {
    return availableDouble(opacity, lowerLimit: 0);
  }

  /// 阴影是否有效
  bool get isElevationAvailable {
    return availableDouble(elevation, lowerLimit: 0);
  }

  /// 外边距是否有效
  bool get isMarginAvailable {
    return availableDouble(margin, lowerLimit: 0) ||
        availableDouble(marginHorizontal, lowerLimit: 0) ||
        availableDouble(marginVertical, lowerLimit: 0) ||
        availableDouble(marginLeft, lowerLimit: 0) ||
        availableDouble(marginRight, lowerLimit: 0) ||
        availableDouble(marginTop, lowerLimit: 0) ||
        availableDouble(marginBottom, lowerLimit: 0);
  }

  /// 边框样式
  BorderStyle get nativeBorderStyle {
    BorderStyle value;
    switch (borderStyle) {
      case ViewStylesBorderStyle.none:
        value = BorderStyle.none;
        break;
      case ViewStylesBorderStyle.solid:
        value = BorderStyle.solid;
        break;
      case ViewStylesBorderStyle.dotted:
      // break;
      case ViewStylesBorderStyle.dashed:
      // break;
      default:
        value = BorderStyle.solid;
    }
    return value;
  }

  /// 弹性布局
  bool get isFlex {
    return display == ViewStylesDisplay.flex;
  }

  /// 叠加布局
  bool get isStack {
    return display == ViewStylesDisplay.stack;
  }

  /// 方向
  Axis get direction {
    return flexDirection == ViewStylesFlexDirection.row ||
            flexDirection == ViewStylesFlexDirection.rowReverse
        ? Axis.horizontal
        : Axis.vertical;
  }

  /// 是否方向-反转
  bool get isReverse {
    return flexDirection == ViewStylesFlexDirection.rowReverse ||
        flexDirection == ViewStylesFlexDirection.columnReverse;
  }

  /// 是否横向
  bool get isRow {
    return direction == Axis.horizontal;
  }

  /// 是否横向-反转
  bool get isRowReverse {
    return isRow && flexDirection == ViewStylesFlexDirection.rowReverse;
  }

  /// 是否纵向-反转
  bool get isColumnReverse {
    return !isRow && flexDirection == ViewStylesFlexDirection.columnReverse;
  }

  /// 是否换行
  bool get isWrap {
    return flexWrap == ViewStylesFlexWrap.wrap;
  }

  /// 换行-主轴 justifyContentOfWrap
  WrapAlignment get nativeWrapAlignment {
    WrapAlignment value;
    switch (justifyContent) {
      case ViewStylesJustifyContent.flexStart:
        value = WrapAlignment.start;
        break;
      case ViewStylesJustifyContent.flexEnd:
        value = WrapAlignment.end;
        break;
      case ViewStylesJustifyContent.center:
        value = WrapAlignment.center;
        break;
      case ViewStylesJustifyContent.spaceBetween:
        value = WrapAlignment.spaceBetween;
        break;
      case ViewStylesJustifyContent.spaceAround:
        value = WrapAlignment.spaceAround;
        break;
      case ViewStylesJustifyContent.spaceEvenly:
        value = WrapAlignment.spaceEvenly;
        break;
      default:
        value = WrapAlignment.start;
    }
    return value;
  }

  /// 换行-交叉轴 alignItemsOfWrap
  WrapCrossAlignment get nativeWrapCrossAlignment {
    WrapCrossAlignment value;
    switch (alignItems) {
      case ViewStylesAlignItems.flexStart:
        value = WrapCrossAlignment.start;
        break;
      case ViewStylesAlignItems.flexEnd:
        value = WrapCrossAlignment.end;
        break;
      case ViewStylesAlignItems.center:
        value = WrapCrossAlignment.center;
        break;
      case ViewStylesAlignItems.stretch:
      // TODO
      // break;
      case ViewStylesAlignItems.baseline:
      // TODO
      // break;
      default:
        value = WrapCrossAlignment.start;
    }
    return value;
  }

  /// 非换行-主轴大小 justifyContentSize
  MainAxisSize get nativeMainAxisSize {
    MainAxisSize value;
    switch (justifyContentSize) {
      case ViewStylesJustifyContentSize.min:
        value = MainAxisSize.min;
        break;
      case ViewStylesJustifyContentSize.max:
        value = MainAxisSize.max;
        break;
      default:
        value = MainAxisSize.max;
    }
    return value;
  }

  /// 非换行-主轴 justifyContent
  MainAxisAlignment get nativeMainAxisAlignment {
    MainAxisAlignment value;
    switch (justifyContent) {
      case ViewStylesJustifyContent.flexStart:
        value = MainAxisAlignment.start;
        break;
      case ViewStylesJustifyContent.flexEnd:
        value = MainAxisAlignment.end;
        break;
      case ViewStylesJustifyContent.center:
        value = MainAxisAlignment.center;
        break;
      case ViewStylesJustifyContent.spaceBetween:
        value = MainAxisAlignment.spaceBetween;
        break;
      case ViewStylesJustifyContent.spaceAround:
        value = MainAxisAlignment.spaceAround;
        break;
      case ViewStylesJustifyContent.spaceEvenly:
        value = MainAxisAlignment.spaceEvenly;
        break;
      default:
        value = MainAxisAlignment.start;
    }
    return value;
  }

  /// 非换行-交叉轴 AlignItems
  CrossAxisAlignment get nativeCrossAxisAlignment {
    CrossAxisAlignment value;
    switch (alignItems) {
      case ViewStylesAlignItems.flexStart:
        value = CrossAxisAlignment.start;
        break;
      case ViewStylesAlignItems.flexEnd:
        value = CrossAxisAlignment.end;
        break;
      case ViewStylesAlignItems.center:
        value = CrossAxisAlignment.center;
        break;
      case ViewStylesAlignItems.stretch:
      // TODO
      // break;
      case ViewStylesAlignItems.baseline:
      // TODO
      //   break;
      default:
        value = CrossAxisAlignment.start;
    }
    return value;
  }

  /// 横向
  TextDirection get nativeTextDirection {
    TextDirection value;
    switch (textDirection) {
      case ViewStylesTextDirection.ltr:
        value = TextDirection.ltr;
        break;
      case ViewStylesTextDirection.rtl:
        value = TextDirection.rtl;
        break;
      default:
        value = TextDirection.ltr;
    }
    return value;
  }

  /// 纵向
  VerticalDirection get nativeVerticalDirection {
    VerticalDirection value;
    switch (verticalDirection) {
      case ViewStylesVerticalDirection.up:
        value = VerticalDirection.up;
        break;
      case ViewStylesVerticalDirection.down:
        value = VerticalDirection.down;
        break;
      default:
        value = VerticalDirection.down;
    }
    return value;
  }

  /// 边框
  Border get nativeBorder {
    if (availableDouble(borderWidth, lowerLimit: 0) ||
        availableDouble(borderTopWidth, lowerLimit: 0) ||
        availableDouble(borderBottomWidth, lowerLimit: 0) ||
        availableDouble(borderLeftWidth, lowerLimit: 0) ||
        availableDouble(borderRightWidth, lowerLimit: 0)) {
      return Border(
        left: (borderLeftWidth ?? borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: borderLeftColor ?? borderColor ?? Colors.black,
                width: borderLeftWidth ?? borderWidth,
                style: nativeBorderStyle,
              ),
        right: (borderRightWidth ?? borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: borderRightColor ?? borderColor ?? Colors.black,
                width: borderRightWidth ?? borderWidth,
                style: nativeBorderStyle,
              ),
        top: (borderTopWidth ?? borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: borderBottomColor ?? borderColor ?? Colors.black,
                width: borderTopWidth ?? borderWidth,
                style: nativeBorderStyle,
              ),
        bottom: (borderBottomWidth ?? borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: borderBottomColor ?? borderColor ?? Colors.black,
                width: borderBottomWidth ?? borderWidth,
                style: nativeBorderStyle,
              ),
      );
    }
    return null;
  }

  /// 边框圆角
  BorderRadius get nativeBorderRadius {
    if (availableDouble(borderRadius, lowerLimit: 0) ||
        availableDouble(borderTopLeftRadius, lowerLimit: 0) ||
        availableDouble(borderTopRightRadius, lowerLimit: 0) ||
        availableDouble(borderBottomLeftRadius, lowerLimit: 0) ||
        availableDouble(borderBottomRightRadius, lowerLimit: 0)) {
      return BorderRadius.only(
        topLeft: Radius.circular(borderTopLeftRadius ?? borderRadius ?? 0.0),
        topRight: Radius.circular(borderTopRightRadius ?? borderRadius ?? 0.0),
        bottomLeft:
            Radius.circular(borderBottomLeftRadius ?? borderRadius ?? 0.0),
        bottomRight:
            Radius.circular(borderBottomRightRadius ?? borderRadius ?? 0.0),
      );
    }
    return BorderRadius.zero;
  }

  /// 阴影
  List<BoxShadow> get nativeBoxShadowList {
    if (shadows != null && shadows.isNotEmpty) {
      return shadows;
    }
    if (shadow != null) {
      return [shadow];
    }
    return null;
  }

  ///
  ViewStyles copyWith({
    ViewStylesAlignItems alignItems,
    double borderBottomWidth,
    double borderLeftWidth,
    double borderRightWidth,
    double borderTopWidth,
    double borderWidth,
    double bottom,
    ViewStylesDisplay display,
    int flex,
    ViewStylesFlexDirection flexDirection,
    ViewStylesFlexWrap flexWrap,
    double height,
    ViewStylesJustifyContent justifyContent,
    ViewStylesJustifyContentSize justifyContentSize,
    double left,
    double margin,
    double marginBottom,
    double marginHorizontal,
    double marginLeft,
    double marginRight,
    double marginTop,
    double marginVertical,
    double maxHeight,
    double maxWidth,
    double minHeight,
    double minWidth,
    ViewStylesOverflow overflow,
    double padding,
    double paddingBottom,
    double paddingHorizontal,
    double paddingLeft,
    double paddingRight,
    double paddingTop,
    double paddingVertical,
    ViewStylesPosition position,
    double right,
    ViewStylesTextDirection textDirection,
    double top,
    ViewStylesVerticalDirection verticalDirection,
    double width,
    int zIndex,
    BoxShadow shadow,
    List<BoxShadow> shadows,
    Color backgroundColor,
    Gradient backgroundGradient,
    DecorationImage backgroundImage,
    Color borderBottomColor,
    double borderBottomLeftRadius,
    double borderBottomRightRadius,
    Color borderColor,
    Color borderLeftColor,
    double borderRadius,
    Color borderRightColor,
    ViewStylesBorderStyle borderStyle,
    Color borderTopColor,
    double borderTopLeftRadius,
    double borderTopRightRadius,
    double opacity,
    double elevation,
  }) {
    return ViewStyles(
      alignItems: alignItems ?? this.alignItems,
      borderBottomWidth: borderBottomWidth ?? this.borderBottomWidth,
      borderLeftWidth: borderLeftWidth ?? this.borderLeftWidth,
      borderRightWidth: borderRightWidth ?? this.borderRightWidth,
      borderTopWidth: borderTopWidth ?? this.borderTopWidth,
      borderWidth: borderWidth ?? this.borderWidth,
      bottom: bottom ?? this.bottom,
      display: display ?? this.display ?? ViewStylesDisplay.flex,
      flex: flex ?? this.flex,
      flexDirection: flexDirection ?? this.flexDirection,
      flexWrap: flexWrap ?? this.flexWrap ?? ViewStylesFlexWrap.nowrap,
      height: height ?? this.height,
      justifyContent: justifyContent ?? this.justifyContent,
      justifyContentSize: justifyContentSize ?? this.justifyContentSize,
      left: left ?? this.left,
      margin: margin ?? this.margin,
      marginBottom: marginBottom ?? this.marginBottom,
      marginHorizontal: marginHorizontal ?? this.marginHorizontal,
      marginLeft: marginLeft ?? this.marginLeft,
      marginRight: marginRight ?? this.marginRight,
      marginTop: marginTop ?? this.marginTop,
      marginVertical: marginVertical ?? this.marginVertical,
      maxHeight: maxHeight ?? this.maxHeight,
      maxWidth: maxWidth ?? this.maxWidth,
      minHeight: minHeight ?? this.minHeight,
      minWidth: minWidth ?? this.minWidth,
      overflow: overflow ?? this.overflow ?? ViewStylesOverflow.visible,
      padding: padding ?? this.padding,
      paddingBottom: paddingBottom ?? this.paddingBottom,
      paddingHorizontal: paddingHorizontal ?? this.paddingHorizontal,
      paddingLeft: paddingLeft ?? this.paddingLeft,
      paddingRight: paddingRight ?? this.paddingRight,
      paddingTop: paddingTop ?? this.paddingTop,
      paddingVertical: paddingVertical ?? this.paddingVertical,
      position: position ?? this.position ?? ViewStylesPosition.relative,
      right: right ?? this.right,
      textDirection:
          textDirection ?? this.textDirection ?? ViewStylesTextDirection.ltr,
      top: top ?? this.top,
      verticalDirection: verticalDirection ??
          this.verticalDirection ??
          ViewStylesVerticalDirection.down,
      width: width ?? this.width,
      zIndex: zIndex ?? this.zIndex ?? 0,
      shadow: shadow ?? this.shadow,
      shadows: shadows ?? this.shadows,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      backgroundGradient: backgroundGradient ?? this.backgroundGradient,
      backgroundImage: backgroundImage ?? this.backgroundImage,
      borderBottomColor: borderBottomColor ?? this.borderBottomColor,
      borderBottomLeftRadius:
          borderBottomLeftRadius ?? this.borderBottomLeftRadius,
      borderBottomRightRadius:
          borderBottomRightRadius ?? this.borderBottomRightRadius,
      borderColor: borderColor ?? this.borderColor,
      borderLeftColor: borderLeftColor ?? this.borderLeftColor,
      borderRadius: borderRadius ?? this.borderRadius,
      borderRightColor: borderRightColor ?? this.borderRightColor,
      borderStyle: borderStyle ?? this.borderStyle,
      borderTopColor: borderTopColor ?? this.borderTopColor,
      borderTopLeftRadius: borderTopLeftRadius ?? this.borderTopLeftRadius,
      borderTopRightRadius: borderTopRightRadius ?? this.borderTopRightRadius,
      opacity: opacity ?? this.opacity,
      elevation: elevation ?? this.elevation,
    );
  }

  ///
  ViewStyles merge(ViewStyles other) {
    return copyWith(
      alignItems: other?.alignItems,
      borderBottomWidth: other?.borderBottomWidth,
      borderLeftWidth: other?.borderLeftWidth,
      borderRightWidth: other?.borderRightWidth,
      borderTopWidth: other?.borderTopWidth,
      borderWidth: other?.borderWidth,
      bottom: other?.bottom,
      display: other?.display,
      flex: other?.flex,
      flexDirection: other?.flexDirection,
      flexWrap: other?.flexWrap,
      height: other?.height,
      justifyContent: other?.justifyContent,
      justifyContentSize: other?.justifyContentSize,
      left: other?.left,
      margin: other?.margin,
      marginBottom: other?.marginBottom,
      marginHorizontal: other?.marginHorizontal,
      marginLeft: other?.marginLeft,
      marginRight: other?.marginRight,
      marginTop: other?.marginTop,
      marginVertical: other?.marginVertical,
      maxHeight: other?.maxHeight,
      maxWidth: other?.maxWidth,
      minHeight: other?.minHeight,
      minWidth: other?.minWidth,
      overflow: other?.overflow,
      padding: other?.padding,
      paddingBottom: other?.paddingBottom,
      paddingHorizontal: other?.paddingHorizontal,
      paddingLeft: other?.paddingLeft,
      paddingRight: other?.paddingRight,
      paddingTop: other?.paddingTop,
      paddingVertical: other?.paddingVertical,
      position: other?.position,
      right: other?.right,
      textDirection: other?.textDirection,
      top: other?.top,
      verticalDirection: other?.verticalDirection,
      width: other?.width,
      zIndex: other?.zIndex,
      shadow: other?.shadow,
      shadows: other?.shadows,
      backgroundColor: other?.backgroundColor,
      backgroundGradient: other?.backgroundGradient,
      backgroundImage: other?.backgroundImage,
      borderBottomColor: other?.borderBottomColor,
      borderBottomLeftRadius: other?.borderBottomLeftRadius,
      borderBottomRightRadius: other?.borderBottomRightRadius,
      borderColor: other?.borderColor,
      borderLeftColor: other?.borderLeftColor,
      borderRadius: other?.borderRadius,
      borderRightColor: other?.borderRightColor,
      borderStyle: other?.borderStyle,
      borderTopColor: other?.borderTopColor,
      borderTopLeftRadius: other?.borderTopLeftRadius,
      borderTopRightRadius: other?.borderTopRightRadius,
      opacity: other?.opacity,
      elevation: other?.elevation,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..defaultDiagnosticsTreeStyle = DiagnosticsTreeStyle.whitespace
      ..emptyBodyDescription = '<no decorations specified>';

    properties.add(
        DiagnosticsProperty<ViewStylesAlignItems>("alignItems", alignItems));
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
    properties.add(DiagnosticsProperty<ViewStylesDisplay>("display", display));
    properties.add(DiagnosticsProperty<int>("flex", flex));
    properties.add(DiagnosticsProperty<ViewStylesFlexDirection>(
        "flexDirection", flexDirection));
    properties
        .add(DiagnosticsProperty<ViewStylesFlexWrap>("flexWrap", flexWrap));
    properties.add(DiagnosticsProperty<double>("height", height));
    properties.add(DiagnosticsProperty<ViewStylesJustifyContent>(
        "justifyContent", justifyContent));
    properties.add(DiagnosticsProperty<ViewStylesJustifyContentSize>(
        "justifyContentSize", justifyContentSize));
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
        .add(DiagnosticsProperty<ViewStylesOverflow>("overflow", overflow));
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
        .add(DiagnosticsProperty<ViewStylesPosition>("position", position));
    properties.add(DiagnosticsProperty<double>("right", right));
    properties.add(DiagnosticsProperty<ViewStylesTextDirection>(
        "textDirection", textDirection));
    properties.add(DiagnosticsProperty<double>("top", top));
    properties.add(DiagnosticsProperty<ViewStylesVerticalDirection>(
        "verticalDirection", verticalDirection));
    properties.add(DiagnosticsProperty<double>("width", width));
    properties.add(DiagnosticsProperty<int>("zIndex", zIndex));
    properties.add(DiagnosticsProperty<BoxShadow>("shadow", shadow));
    properties.add(DiagnosticsProperty<List<BoxShadow>>("shadows", shadows));
    properties
        .add(DiagnosticsProperty<Color>("backgroundColor", backgroundColor));
    properties.add(DiagnosticsProperty<Gradient>(
        "backgroundGradient", backgroundGradient));
    properties.add(DiagnosticsProperty<DecorationImage>(
        "backgroundImage", backgroundImage));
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
        DiagnosticsProperty<ViewStylesBorderStyle>("borderStyle", borderStyle));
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
