// ignore_for_file: avoid_redundant_argument_values
// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';

import 'package:weclubbing/design_widgets/stylesheet/stylesheet.dart';

import 'package:weclubbing/design_widgets/view/view_styles.dart';

/// 视图
class View extends StatelessWidget {
  /// 动画
  final bool animate;

  /// 样式
  final ViewStyles styles;

  /// 子元素
  final List<Widget> children;

  /// 构造
  const View({
    Key key,
    this.animate = false,
    this.styles,
    this.children,
  }) : super(key: key);

  /// 判断数值是否有效
  bool availableDouble(double value, {double available}) {
    if (value != null) {
      if (available != null) {
        return value > available;
      }
      return true;
    }
    return false;
  }

  /// 排序子元素
  List<Widget> sortWidgets(List<Widget> widgets) {
    final List<Widget> sorts = [...widgets];
    sorts.sort((dynamic a, dynamic b) {
      if (a?.styles?.layout != null && b?.styles?.layout != null) {
        return (a.styles as ViewStyles)
            .layout
            .zIndex
            .compareTo((b.styles as ViewStyles).layout.zIndex);
      } else {
        return 0;
      }
    });
    return sorts;
  }

  /// 排序后的子元素
  List<Widget> get sortedChildren {
    final List<Widget> relatives = [];
    final List<Widget> absolutes = [];
    for (final dynamic value in children) {
      if (value?.styles?.layout != null &&
          (value.styles as ViewStyles).layout.position ==
              StylesheetPosition.absolute) {
        absolutes.add(value as Widget);
      } else {
        relatives.add(value as Widget);
      }
    }
    return [...sortWidgets(relatives), ...sortWidgets(absolutes)];
  }

  /// 隐藏
  bool get shouldRender {
    if (styles == null ||
        styles.layout == null ||
        styles.layout.display == StylesheetDisplay.none) {
      return false;
    }
    return true;
  }

  /// 弹性布局
  bool get isFlex {
    final layout = styles.layout;
    return layout.display == StylesheetDisplay.flex;
  }

  /// 叠加布局
  bool get isStack {
    final layout = styles.layout;
    return layout.display == StylesheetDisplay.stack;
  }

  /// 方向
  Axis get direction {
    final layout = styles.layout;
    return layout.flexDirection == StylesheetFlexDirection.row ||
            layout.flexDirection == StylesheetFlexDirection.rowReverse
        ? Axis.horizontal
        : Axis.vertical;
  }

  /// 是否方向-反转
  bool get isReverse {
    final layout = styles.layout;
    return layout.flexDirection == StylesheetFlexDirection.rowReverse ||
        layout.flexDirection == StylesheetFlexDirection.columnReverse;
  }

  /// 是否横向
  bool get isRow {
    return direction == Axis.horizontal;
  }

  /// 是否横向-反转
  bool get isRowReverse {
    final layout = styles.layout;
    return isRow && layout.flexDirection == StylesheetFlexDirection.rowReverse;
  }

  /// 是否纵向-反转
  bool get isColumnReverse {
    final layout = styles.layout;
    return !isRow &&
        layout.flexDirection == StylesheetFlexDirection.columnReverse;
  }

  /// 是否换行
  bool get isWrap {
    final layout = styles.layout;
    return layout.flexWrap == StylesheetFlexWrap.wrap;
  }

  /// 换行-主轴
  WrapAlignment get justifyContentOfWrap {
    final layout = styles.layout;
    WrapAlignment value;
    switch (layout.justifyContent) {
      case StylesheetJustifyContent.flexStart:
        value = WrapAlignment.start;
        break;
      case StylesheetJustifyContent.flexEnd:
        value = WrapAlignment.end;
        break;
      case StylesheetJustifyContent.center:
        value = WrapAlignment.center;
        break;
      case StylesheetJustifyContent.spaceBetween:
        value = WrapAlignment.spaceBetween;
        break;
      case StylesheetJustifyContent.spaceAround:
        value = WrapAlignment.spaceAround;
        break;
      case StylesheetJustifyContent.spaceEvenly:
        value = WrapAlignment.spaceEvenly;
        break;
      default:
        value = WrapAlignment.start;
    }
    return value;
  }

  /// 换行-交叉轴
  WrapCrossAlignment get alignItemsOfWrap {
    final layout = styles.layout;
    WrapCrossAlignment value;
    switch (layout.alignItems) {
      case StylesheetAlignItems.flexStart:
        value = WrapCrossAlignment.start;
        break;
      case StylesheetAlignItems.flexEnd:
        value = WrapCrossAlignment.end;
        break;
      case StylesheetAlignItems.center:
        value = WrapCrossAlignment.center;
        break;
      case StylesheetAlignItems.stretch:
      // TODO
      // break;
      case StylesheetAlignItems.baseline:
      // TODO
      //   break;
      default:
        value = WrapCrossAlignment.start;
    }
    return value;
  }

  /// 非换行-主轴
  MainAxisAlignment get justifyContent {
    final layout = styles.layout;
    MainAxisAlignment value;
    switch (layout.justifyContent) {
      case StylesheetJustifyContent.flexStart:
        value = MainAxisAlignment.start;
        break;
      case StylesheetJustifyContent.flexEnd:
        value = MainAxisAlignment.end;
        break;
      case StylesheetJustifyContent.center:
        value = MainAxisAlignment.center;
        break;
      case StylesheetJustifyContent.spaceBetween:
        value = MainAxisAlignment.spaceBetween;
        break;
      case StylesheetJustifyContent.spaceAround:
        value = MainAxisAlignment.spaceAround;
        break;
      case StylesheetJustifyContent.spaceEvenly:
        value = MainAxisAlignment.spaceEvenly;
        break;
      default:
        value = MainAxisAlignment.start;
    }
    return value;
  }

  /// 非换行-交叉轴
  CrossAxisAlignment get alignItems {
    final layout = styles.layout;
    CrossAxisAlignment value;
    switch (layout.alignItems) {
      case StylesheetAlignItems.flexStart:
        value = CrossAxisAlignment.start;
        break;
      case StylesheetAlignItems.flexEnd:
        value = CrossAxisAlignment.end;
        break;
      case StylesheetAlignItems.center:
        value = CrossAxisAlignment.center;
        break;
      case StylesheetAlignItems.stretch:
      // TODO
      // break;
      case StylesheetAlignItems.baseline:
      // TODO
      //   break;
      default:
        value = CrossAxisAlignment.start;
    }
    return value;
  }

  /// 横向
  TextDirection get textDirection {
    final layout = styles.layout;
    TextDirection value;
    switch (layout.textDirection) {
      case StylesheetTextDirection.ltr:
        value = TextDirection.ltr;
        break;
      case StylesheetTextDirection.rtl:
        value = TextDirection.rtl;
        break;
      default:
        value = TextDirection.ltr;
    }
    return value;
  }

  /// 纵向
  VerticalDirection get verticalDirection {
    final layout = styles.layout;
    VerticalDirection value;
    switch (layout.verticalDirection) {
      case StylesheetVerticalDirection.up:
        value = VerticalDirection.up;
        break;
      case StylesheetVerticalDirection.down:
        value = VerticalDirection.down;
        break;
      default:
        value = VerticalDirection.down;
    }
    return value;
  }

  /// 边框样式
  BorderStyle get borderStyle {
    BorderStyle value;
    switch (styles.borderStyle) {
      case StylesheetBorderStyle.none:
        value = BorderStyle.none;
        break;
      case StylesheetBorderStyle.solid:
        value = BorderStyle.solid;
        break;
      case StylesheetBorderStyle.dotted:
      // break;
      case StylesheetBorderStyle.dashed:
      // break;
      default:
        value = BorderStyle.solid;
    }
    return value;
  }

  /// 边框
  Border get border {
    // 布局
    final layout = styles.layout;
    if (availableDouble(layout.borderWidth, available: 0) ||
        availableDouble(layout.borderTopWidth, available: 0) ||
        availableDouble(layout.borderBottomWidth, available: 0) ||
        availableDouble(layout.borderLeftWidth, available: 0) ||
        availableDouble(layout.borderRightWidth, available: 0)) {
      return Border(
        left: (layout.borderLeftWidth ?? layout.borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: styles.borderLeftColor ?? Colors.black,
                width: layout.borderLeftWidth ?? layout.borderWidth,
                style: borderStyle),
        right: (layout.borderRightWidth ?? layout.borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: styles.borderRightColor ?? Colors.black,
                width: layout.borderRightWidth ?? layout.borderWidth,
                style: borderStyle),
        top: (layout.borderTopWidth ?? layout.borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: styles.borderBottomColor ?? Colors.black,
                width: layout.borderTopWidth ?? layout.borderWidth,
                style: borderStyle),
        bottom: (layout.borderBottomWidth ?? layout.borderWidth) == null
            ? BorderSide.none
            : BorderSide(
                color: styles.borderBottomColor ?? Colors.black,
                width: layout.borderBottomWidth ?? layout.borderWidth,
                style: borderStyle),
      );
    }
    return null;
  }

  /// 边框圆角
  BorderRadius get borderRadius {
    if (availableDouble(styles.borderRadius, available: 0) ||
        availableDouble(styles.borderTopLeftRadius, available: 0) ||
        availableDouble(styles.borderTopRightRadius, available: 0) ||
        availableDouble(styles.borderBottomLeftRadius, available: 0) ||
        availableDouble(styles.borderBottomRightRadius, available: 0)) {
      return BorderRadius.only(
        topLeft: Radius.circular(
            styles.borderTopLeftRadius ?? styles.borderRadius ?? 0.0),
        topRight: Radius.circular(
            styles.borderTopRightRadius ?? styles.borderRadius ?? 0.0),
        bottomLeft: Radius.circular(
            styles.borderBottomLeftRadius ?? styles.borderRadius ?? 0.0),
        bottomRight: Radius.circular(
            styles.borderBottomRightRadius ?? styles.borderRadius ?? 0.0),
      );
    }
    return BorderRadius.zero;
  }

  /// 父元素
  Widget styledView({Widget child}) {
    // 布局
    final layout = styles.layout;

    // 父元素
    Widget styledWidget = Styled.widget(child: child);

    // 内边距
    if (availableDouble(layout.padding, available: 0) ||
        availableDouble(layout.paddingHorizontal, available: 0) ||
        availableDouble(layout.paddingVertical, available: 0) ||
        availableDouble(layout.paddingLeft, available: 0) ||
        availableDouble(layout.paddingRight, available: 0) ||
        availableDouble(layout.paddingTop, available: 0) ||
        availableDouble(layout.paddingBottom, available: 0)) {
      styledWidget = styledWidget.padding(
        all: layout.padding,
        horizontal: layout.paddingHorizontal,
        vertical: layout.paddingVertical,
        top: layout.paddingTop,
        bottom: layout.paddingBottom,
        left: layout.paddingLeft,
        right: layout.paddingRight,
        animate: animate,
      );
    }

    // 宽高
    if (availableDouble(layout.width, available: 0) ||
        availableDouble(layout.minWidth, available: 0) ||
        availableDouble(layout.height, available: 0) ||
        availableDouble(layout.minHeight, available: 0)) {
      styledWidget = styledWidget.constrained(
        width: layout.width,
        height: layout.height,
        animate: animate,
      );
    }

    styledWidget = styledWidget.decorated(
      color: styles.backgroundColor,
      // DecorationImage image,
      border: border,
      borderRadius: borderRadius,
      // TODO
      // List<BoxShadow> boxShadow,
      // Gradient gradient,
      // BlendMode backgroundBlendMode,
      // shape: BoxShape.rectangle,
      // DecorationPosition position = DecorationPosition.background,
      animate: animate,
    );

    if (layout.overflow == StylesheetOverflow.hidden) {
      styledWidget = styledWidget.clipRRect(
        all: styles.borderRadius ?? 0.0,
        topLeft: styles.borderTopLeftRadius ?? styles.borderRadius ?? 0.0,
        topRight: styles.borderTopRightRadius ?? styles.borderRadius ?? 0.0,
        bottomLeft: styles.borderBottomLeftRadius ?? styles.borderRadius ?? 0.0,
        bottomRight:
            styles.borderBottomRightRadius ?? styles.borderRadius ?? 0.0,
        animate: animate,
      );
    }

    if (availableDouble(styles.opacity, available: 0)) {
      styledWidget = styledWidget.opacity(
        styles.opacity,
        animate: animate,
      );
    }

    if (availableDouble(styles.elevation, available: 0)) {
      styledWidget = styledWidget.elevation(styles.elevation);
    }

    // 外边距
    if (availableDouble(layout.margin, available: 0) ||
        availableDouble(layout.marginHorizontal, available: 0) ||
        availableDouble(layout.marginVertical, available: 0) ||
        availableDouble(layout.marginLeft, available: 0) ||
        availableDouble(layout.marginRight, available: 0) ||
        availableDouble(layout.marginTop, available: 0) ||
        availableDouble(layout.marginBottom, available: 0)) {
      styledWidget = styledWidget.padding(
        all: layout.margin,
        horizontal: layout.marginHorizontal,
        vertical: layout.marginVertical,
        top: layout.marginTop,
        bottom: layout.marginBottom,
        left: layout.marginLeft,
        right: layout.marginRight,
        animate: animate,
      );
    }

    // 定位
    if (layout.position == StylesheetPosition.absolute) {
      styledWidget = styledWidget.positioned(
        left: layout.left,
        top: layout.top,
        right: layout.right,
        bottom: layout.bottom,
        animate: animate,
      );
    }

    // flex
    if (layout.position == StylesheetPosition.relative && layout.flex != null) {
      styledWidget = styledWidget.expanded(flex: layout.flex);
    }

    // 返回
    return styledWidget;
  }

  /// 渲染
  Widget renderView() {
    // 无内容
    Widget renderWidget = Container(width: 0, height: 0);

    // 有内容
    if (children != null && children.isNotEmpty) {
      // 流式布局
      if (isFlex) {
        // 换行
        if (isWrap) {
          renderWidget = Wrap(
            direction: direction,
            alignment: justifyContentOfWrap,
            runAlignment: justifyContentOfWrap,
            crossAxisAlignment: alignItemsOfWrap,
            children: isReverse ? children.reversed.toList() : children,
          );
        }
        // 非换行
        else {
          // 横向
          if (isRow) {
            renderWidget =
                (isRowReverse ? children.reversed.toList() : children).toRow(
              mainAxisAlignment: justifyContent,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: alignItems,
              textDirection: textDirection,
              verticalDirection: verticalDirection,
            );
          } else {
            // 纵向
            renderWidget =
                (isColumnReverse ? children.reversed.toList() : children)
                    .toColumn(
              mainAxisAlignment: justifyContent,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: alignItems,
              textDirection: textDirection,
              verticalDirection: verticalDirection,
            );
          }
        }
      }
      // 叠加布局
      else if (isStack) {
        renderWidget = sortedChildren.toStack(
          textDirection: textDirection,
        );
      }
    }

    // 父元素填充
    return renderWidget.parent(styledView);
  }

  /// 构建
  @override
  Widget build(BuildContext context) {
    // 隐藏
    if (!shouldRender) {
      return Container(width: 0, height: 0);
    }
    return renderView();
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DiagnosticsProperty<bool>('animate', animate));
    properties.add(DiagnosticsProperty<ViewStyles>('styles', styles));
    properties.add(DiagnosticsProperty<List<Widget>>('children', children));
  }
}
