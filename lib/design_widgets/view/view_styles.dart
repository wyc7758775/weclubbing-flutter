import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/view/view_styles_types.dart';

/// 容器视图样式
class DSViewStyles with Diagnosticable {
  ///
  const DSViewStyles({
    this.alignItems,
    this.borderBottomWidth,
    this.borderLeftWidth,
    this.borderRightWidth,
    this.borderTopWidth,
    this.borderWidth,
    this.bottom,
    this.display,
    this.stackAlignment,
    this.flex,
    this.flexDirection,
    this.flexWrap,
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
    this.overflow = DSViewStylesOverflow.visible,
    this.padding,
    this.paddingBottom,
    this.paddingHorizontal,
    this.paddingLeft,
    this.paddingRight,
    this.paddingTop,
    this.paddingVertical,
    this.position = DSViewStylesPosition.relative,
    this.right,
    this.textDirection = DSViewStylesTextDirection.ltr,
    this.top,
    this.verticalDirection = DSViewStylesVerticalDirection.down,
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

  ///
  final DSViewStylesAlignItems? alignItems;

  ///
  final double? borderBottomWidth;

  ///
  final double? borderLeftWidth;

  ///
  final double? borderRightWidth;

  ///
  final double? borderTopWidth;

  ///
  final double? borderWidth;

  ///
  final double? bottom;

  ///
  final DSViewStylesDisplay? display;

  ///
  final DSViewStylesStackAlignment? stackAlignment;

  ///
  final int? flex;

  ///
  final DSViewStylesFlexDirection? flexDirection;

  ///
  final DSViewStylesFlexWrap? flexWrap;

  ///
  final double? height;

  ///
  final DSViewStylesJustifyContent? justifyContent;

  ///
  final DSViewStylesJustifyContentSize? justifyContentSize;

  ///
  final double? left;

  ///
  final double? margin;

  ///
  final double? marginBottom;

  ///
  final double? marginHorizontal;

  ///
  final double? marginLeft;

  ///
  final double? marginRight;

  ///
  final double? marginTop;

  ///
  final double? marginVertical;

  ///
  final double? maxHeight;

  ///
  final double? maxWidth;

  ///
  final double? minHeight;

  ///
  final double? minWidth;

  ///
  final DSViewStylesOverflow overflow;

  ///
  final double? padding;

  ///
  final double? paddingBottom;

  ///
  final double? paddingHorizontal;

  ///
  final double? paddingLeft;

  ///
  final double? paddingRight;

  ///
  final double? paddingTop;

  ///
  final double? paddingVertical;

  ///
  final DSViewStylesPosition position;

  ///
  final double? right;

  ///
  final DSViewStylesTextDirection textDirection;

  ///
  final double? top;

  ///
  final DSViewStylesVerticalDirection verticalDirection;

  ///
  final double? width;

  ///
  final int zIndex;

  ///
  final BoxShadow? shadow;

  ///
  final List<BoxShadow>? shadows;

  ///
  final Color? backgroundColor;

  ///
  final Gradient? backgroundGradient;

  ///
  final DecorationImage? backgroundImage;

  ///
  final Color? borderBottomColor;

  ///
  final double? borderBottomLeftRadius;

  ///
  final double? borderBottomRightRadius;

  ///
  final Color? borderColor;

  ///
  final Color? borderLeftColor;

  ///
  final double? borderRadius;

  ///
  final Color? borderRightColor;

  ///
  final DSViewStylesBorderStyle? borderStyle;

  ///
  final Color? borderTopColor;

  ///
  final double? borderTopLeftRadius;

  ///
  final double? borderTopRightRadius;

  ///
  final double? opacity;

  ///
  final double? elevation;

  /// 判断double数值是否有效
  bool availableDouble(double? value, double lowerLimit) {
    if (value == null) {
      return false;
    }
    return value > lowerLimit;
  }

  /// 内边距是否有效
  bool get isPaddingAvailable {
    return availableDouble(padding, 0) ||
        availableDouble(paddingHorizontal, 0) ||
        availableDouble(paddingVertical, 0) ||
        availableDouble(paddingLeft, 0) ||
        availableDouble(paddingRight, 0) ||
        availableDouble(paddingTop, 0) ||
        availableDouble(paddingBottom, 0);
  }

  /// 内边距是否有效
  bool get isLayoutAvailable {
    return availableDouble(width, 0) ||
        availableDouble(minWidth, 0) ||
        availableDouble(maxWidth, 0) ||
        availableDouble(height, 0) ||
        availableDouble(minHeight, 0) ||
        availableDouble(maxHeight, 0);
  }

  /// 透明度是否有效
  bool get isOpacityAvailable {
    return availableDouble(opacity, 0);
  }

  /// 阴影是否有效
  bool get isElevationAvailable {
    return availableDouble(elevation, 0);
  }

  /// 外边距是否有效
  bool get isMarginAvailable {
    return availableDouble(margin, 0) ||
        availableDouble(marginHorizontal, 0) ||
        availableDouble(marginVertical, 0) ||
        availableDouble(marginLeft, 0) ||
        availableDouble(marginRight, 0) ||
        availableDouble(marginTop, 0) ||
        availableDouble(marginBottom, 0);
  }

  /// 布局约束
  BoxConstraints? get constraints {
    if (!isLayoutAvailable) {
      return null;
    }
    return BoxConstraints(
      minWidth: minWidth ?? 0,
      maxWidth: maxWidth ?? double.infinity,
      minHeight: minHeight ?? 0,
      maxHeight: maxHeight ?? double.infinity,
    ).tighten(width: width, height: height);
  }

  /// 计算后最小宽
  double? get computedMinWidth {
    if (constraints == null) {
      return null;
    }
    return constraints!.minWidth;
  }

  /// 计算后最大宽
  double? get computedMaxWidth {
    if (constraints == null) {
      return null;
    }
    return constraints!.maxWidth;
  }

  /// 计算后最小高
  double? get computedMinHeight {
    if (constraints == null) {
      return null;
    }
    return constraints!.minHeight;
  }

  /// 计算后最大高
  double? get computedMaxHeight {
    if (constraints == null) {
      return null;
    }
    return constraints!.minHeight;
  }

  /// 边框样式
  BorderStyle get nativeBorderStyle {
    BorderStyle value;
    switch (borderStyle) {
      case DSViewStylesBorderStyle.none:
        value = BorderStyle.none;
        break;
      case DSViewStylesBorderStyle.solid:
        value = BorderStyle.solid;
        break;
      case DSViewStylesBorderStyle.dotted:
      // break;
      case DSViewStylesBorderStyle.dashed:
      // break;
      default:
        value = BorderStyle.solid;
    }
    return value;
  }

  /// 隐藏
  bool get isBlock {
    return display == DSViewStylesDisplay.block;
  }

  /// 弹性布局
  bool get isFlex {
    return display == null ||
        display == DSViewStylesDisplay.flex ||
        justifyContent != null ||
        alignItems != null ||
        flexDirection != null ||
        flexWrap != null;
  }

  /// 叠加布局
  bool get isStack {
    return display == DSViewStylesDisplay.stack;
  }

  /// 隐藏
  bool get isNone {
    return display == DSViewStylesDisplay.none;
  }

  /// 叠加布局方向
  AlignmentGeometry get nativeStackAlignment {
    late AlignmentGeometry value;
    switch (stackAlignment) {
      case DSViewStylesStackAlignment.topStart:
        value = AlignmentDirectional.topStart;
        break;
      case DSViewStylesStackAlignment.topCenter:
        value = AlignmentDirectional.topCenter;
        break;
      case DSViewStylesStackAlignment.topEnd:
        value = AlignmentDirectional.topEnd;
        break;
      case DSViewStylesStackAlignment.centerStart:
        value = AlignmentDirectional.centerStart;
        break;
      case DSViewStylesStackAlignment.center:
        value = AlignmentDirectional.center;
        break;
      case DSViewStylesStackAlignment.centerEnd:
        value = AlignmentDirectional.centerEnd;
        break;
      case DSViewStylesStackAlignment.bottomStart:
        value = AlignmentDirectional.bottomStart;
        break;
      case DSViewStylesStackAlignment.bottomCenter:
        value = AlignmentDirectional.bottomCenter;
        break;
      case DSViewStylesStackAlignment.bottomEnd:
        value = AlignmentDirectional.bottomEnd;
        break;
      default:
        value = AlignmentDirectional.topStart;
        break;
    }
    return value;
  }

  /// 方向
  Axis get direction {
    return flexDirection == null ||
            flexDirection == DSViewStylesFlexDirection.row ||
            flexDirection == DSViewStylesFlexDirection.rowReverse
        ? Axis.horizontal
        : Axis.vertical;
  }

  /// 是否方向-反转
  bool get isReverse {
    return flexDirection == DSViewStylesFlexDirection.rowReverse ||
        flexDirection == DSViewStylesFlexDirection.columnReverse;
  }

  /// 是否横向
  bool get isRow {
    return direction == Axis.horizontal;
  }

  /// 是否横向-反转
  bool get isRowReverse {
    return isRow && flexDirection == DSViewStylesFlexDirection.rowReverse;
  }

  /// 是否纵向-反转
  bool get isColumnReverse {
    return !isRow && flexDirection == DSViewStylesFlexDirection.columnReverse;
  }

  /// 是否换行
  bool get isWrap {
    return flexWrap != null && flexWrap == DSViewStylesFlexWrap.wrap;
  }

  /// 换行-主轴 justifyContentOfWrap
  WrapAlignment get nativeWrapAlignment {
    WrapAlignment value;
    switch (justifyContent) {
      case DSViewStylesJustifyContent.flexStart:
        value = WrapAlignment.start;
        break;
      case DSViewStylesJustifyContent.flexEnd:
        value = WrapAlignment.end;
        break;
      case DSViewStylesJustifyContent.center:
        value = WrapAlignment.center;
        break;
      case DSViewStylesJustifyContent.spaceBetween:
        value = WrapAlignment.spaceBetween;
        break;
      case DSViewStylesJustifyContent.spaceAround:
        value = WrapAlignment.spaceAround;
        break;
      case DSViewStylesJustifyContent.spaceEvenly:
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
      case DSViewStylesAlignItems.flexStart:
        value = WrapCrossAlignment.start;
        break;
      case DSViewStylesAlignItems.flexEnd:
        value = WrapCrossAlignment.end;
        break;
      case DSViewStylesAlignItems.center:
        value = WrapCrossAlignment.center;
        break;
      case DSViewStylesAlignItems.stretch:
      // TODO
      // break;
      case DSViewStylesAlignItems.baseline:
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
      case DSViewStylesJustifyContentSize.min:
        value = MainAxisSize.min;
        break;
      case DSViewStylesJustifyContentSize.max:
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
      case DSViewStylesJustifyContent.flexStart:
        value = MainAxisAlignment.start;
        break;
      case DSViewStylesJustifyContent.flexEnd:
        value = MainAxisAlignment.end;
        break;
      case DSViewStylesJustifyContent.center:
        value = MainAxisAlignment.center;
        break;
      case DSViewStylesJustifyContent.spaceBetween:
        value = MainAxisAlignment.spaceBetween;
        break;
      case DSViewStylesJustifyContent.spaceAround:
        value = MainAxisAlignment.spaceAround;
        break;
      case DSViewStylesJustifyContent.spaceEvenly:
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
      case DSViewStylesAlignItems.flexStart:
        value = CrossAxisAlignment.start;
        break;
      case DSViewStylesAlignItems.flexEnd:
        value = CrossAxisAlignment.end;
        break;
      case DSViewStylesAlignItems.center:
        value = CrossAxisAlignment.center;
        break;
      case DSViewStylesAlignItems.stretch:
      // TODO
      // break;
      case DSViewStylesAlignItems.baseline:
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
      case DSViewStylesTextDirection.ltr:
        value = TextDirection.ltr;
        break;
      case DSViewStylesTextDirection.rtl:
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
      case DSViewStylesVerticalDirection.up:
        value = VerticalDirection.up;
        break;
      case DSViewStylesVerticalDirection.down:
        value = VerticalDirection.down;
        break;
      default:
        value = VerticalDirection.down;
    }
    return value;
  }

  /// 边框
  Border? get nativeBorder {
    if (availableDouble(borderWidth, 0) ||
        availableDouble(borderTopWidth, 0) ||
        availableDouble(borderBottomWidth, 0) ||
        availableDouble(borderLeftWidth, 0) ||
        availableDouble(borderRightWidth, 0)) {
      return Border(
        left: (borderLeftWidth ?? borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: borderLeftColor ?? borderColor ?? Colors.black,
                width: borderLeftWidth ?? borderWidth ?? 0,
                style: nativeBorderStyle,
              ),
        right: (borderRightWidth ?? borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: borderRightColor ?? borderColor ?? Colors.black,
                width: borderRightWidth ?? borderWidth ?? 0,
                style: nativeBorderStyle,
              ),
        top: (borderTopWidth ?? borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: borderBottomColor ?? borderColor ?? Colors.black,
                width: borderTopWidth ?? borderWidth ?? 0,
                style: nativeBorderStyle,
              ),
        bottom: (borderBottomWidth ?? borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: borderBottomColor ?? borderColor ?? Colors.black,
                width: borderBottomWidth ?? borderWidth ?? 0,
                style: nativeBorderStyle,
              ),
      );
    }
    return null;
  }

  /// 边框圆角
  BorderRadius? get nativeBorderRadius {
    if (availableDouble(borderRadius, 0) ||
        availableDouble(borderTopLeftRadius, 0) ||
        availableDouble(borderTopRightRadius, 0) ||
        availableDouble(borderBottomLeftRadius, 0) ||
        availableDouble(borderBottomRightRadius, 0)) {
      return BorderRadius.only(
        topLeft: Radius.circular(borderTopLeftRadius ?? borderRadius ?? 0.0),
        topRight: Radius.circular(borderTopRightRadius ?? borderRadius ?? 0.0),
        bottomLeft:
            Radius.circular(borderBottomLeftRadius ?? borderRadius ?? 0.0),
        bottomRight:
            Radius.circular(borderBottomRightRadius ?? borderRadius ?? 0.0),
      );
    }
    return null;
  }

  /// 阴影
  List<BoxShadow>? get nativeBoxShadowList {
    if (shadows != null && shadows!.isNotEmpty) {
      return shadows;
    }
    if (shadow != null) {
      return [shadow!];
    }
    return null;
  }

  ///
  DSViewStyles copyWith({
    DSViewStylesAlignItems? alignItems,
    double? borderBottomWidth,
    double? borderLeftWidth,
    double? borderRightWidth,
    double? borderTopWidth,
    double? borderWidth,
    double? bottom,
    DSViewStylesDisplay? display,
    DSViewStylesStackAlignment? stackAlignment,
    int? flex,
    DSViewStylesFlexDirection? flexDirection,
    DSViewStylesFlexWrap? flexWrap,
    double? height,
    DSViewStylesJustifyContent? justifyContent,
    DSViewStylesJustifyContentSize? justifyContentSize,
    double? left,
    double? margin,
    double? marginBottom,
    double? marginHorizontal,
    double? marginLeft,
    double? marginRight,
    double? marginTop,
    double? marginVertical,
    double? maxHeight,
    double? maxWidth,
    double? minHeight,
    double? minWidth,
    DSViewStylesOverflow? overflow,
    double? padding,
    double? paddingBottom,
    double? paddingHorizontal,
    double? paddingLeft,
    double? paddingRight,
    double? paddingTop,
    double? paddingVertical,
    DSViewStylesPosition? position,
    double? right,
    DSViewStylesTextDirection? textDirection,
    double? top,
    DSViewStylesVerticalDirection? verticalDirection,
    double? width,
    int? zIndex,
    BoxShadow? shadow,
    List<BoxShadow>? shadows,
    Color? backgroundColor,
    Gradient? backgroundGradient,
    DecorationImage? backgroundImage,
    Color? borderBottomColor,
    double? borderBottomLeftRadius,
    double? borderBottomRightRadius,
    Color? borderColor,
    Color? borderLeftColor,
    double? borderRadius,
    Color? borderRightColor,
    DSViewStylesBorderStyle? borderStyle,
    Color? borderTopColor,
    double? borderTopLeftRadius,
    double? borderTopRightRadius,
    double? opacity,
    double? elevation,
  }) {
    return DSViewStyles(
      alignItems: alignItems ?? this.alignItems,
      borderBottomWidth: borderBottomWidth ?? this.borderBottomWidth,
      borderLeftWidth: borderLeftWidth ?? this.borderLeftWidth,
      borderRightWidth: borderRightWidth ?? this.borderRightWidth,
      borderTopWidth: borderTopWidth ?? this.borderTopWidth,
      borderWidth: borderWidth ?? this.borderWidth,
      bottom: bottom ?? this.bottom,
      display: display ?? this.display,
      stackAlignment: stackAlignment ?? this.stackAlignment,
      flex: flex ?? this.flex,
      flexDirection: flexDirection ?? this.flexDirection,
      flexWrap: flexWrap ?? this.flexWrap,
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
      overflow: overflow ?? this.overflow,
      padding: padding ?? this.padding,
      paddingBottom: paddingBottom ?? this.paddingBottom,
      paddingHorizontal: paddingHorizontal ?? this.paddingHorizontal,
      paddingLeft: paddingLeft ?? this.paddingLeft,
      paddingRight: paddingRight ?? this.paddingRight,
      paddingTop: paddingTop ?? this.paddingTop,
      paddingVertical: paddingVertical ?? this.paddingVertical,
      position: position ?? this.position,
      right: right ?? this.right,
      textDirection: textDirection ?? this.textDirection,
      top: top ?? this.top,
      verticalDirection: verticalDirection ?? this.verticalDirection,
      width: width ?? this.width,
      zIndex: zIndex ?? this.zIndex,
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
  DSViewStyles merge(DSViewStyles? other) {
    return copyWith(
      alignItems: other?.alignItems,
      borderBottomWidth: other?.borderBottomWidth,
      borderLeftWidth: other?.borderLeftWidth,
      borderRightWidth: other?.borderRightWidth,
      borderTopWidth: other?.borderTopWidth,
      borderWidth: other?.borderWidth,
      bottom: other?.bottom,
      display: other?.display,
      stackAlignment: other?.stackAlignment,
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
        DiagnosticsProperty<DSViewStylesAlignItems>("alignItems", alignItems));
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
    properties
        .add(DiagnosticsProperty<DSViewStylesDisplay>("display", display));
    properties.add(DiagnosticsProperty<DSViewStylesStackAlignment>(
        "stackAlignment", stackAlignment));
    properties.add(DiagnosticsProperty<int>("flex", flex));
    properties.add(DiagnosticsProperty<DSViewStylesFlexDirection>(
        "flexDirection", flexDirection));
    properties
        .add(DiagnosticsProperty<DSViewStylesFlexWrap>("flexWrap", flexWrap));
    properties.add(DiagnosticsProperty<double>("height", height));
    properties.add(DiagnosticsProperty<DSViewStylesJustifyContent>(
        "justifyContent", justifyContent));
    properties.add(DiagnosticsProperty<DSViewStylesJustifyContentSize>(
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
        .add(DiagnosticsProperty<DSViewStylesOverflow>("overflow", overflow));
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
        .add(DiagnosticsProperty<DSViewStylesPosition>("position", position));
    properties.add(DiagnosticsProperty<double>("right", right));
    properties.add(DiagnosticsProperty<DSViewStylesTextDirection>(
        "textDirection", textDirection));
    properties.add(DiagnosticsProperty<double>("top", top));
    properties.add(DiagnosticsProperty<DSViewStylesVerticalDirection>(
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
    properties.add(DiagnosticsProperty<DSViewStylesBorderStyle>(
        "borderStyle", borderStyle));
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
