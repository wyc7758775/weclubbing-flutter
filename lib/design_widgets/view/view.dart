// ignore_for_file: avoid_redundant_argument_values
// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';

import 'package:weclubbing/design_widgets/view/view_styles_types.dart';
import 'package:weclubbing/design_widgets/view/view_styles.dart';

/// 视图
class DSView extends StatelessWidget {
  /// 构造
  DSView({
    Key? key,
    DSViewStyles? styles,
    this.child,
    this.children,
  })  : styles = styles ?? DSViewStyles(),
        super(key: key);

  /// 样式
  final DSViewStyles styles;

  /// 子元素(仅display 为 block 时应用)
  final Widget? child;

  /// 子元素集
  final List<Widget>? children;

  /// 排序子元素集
  List<Widget> sortWidgets(List<Widget> widgets) {
    final List<Widget> sorts = [...widgets];
    sorts.sort((dynamic a, dynamic b) {
      if (a?.styles != null &&
          b?.styles != null &&
          a.styles is DSViewStyles &&
          b.styles is DSViewStyles) {
        return (a.styles as DSViewStyles)
            .zIndex
            .compareTo((b.styles as DSViewStyles).zIndex);
      } else {
        return 0;
      }
    });
    return sorts;
  }

  /// 排序后的子元素集
  List<Widget> get sortedChildren {
    final List<Widget> relatives = [];
    final List<Widget> absolutes = [];
    for (final dynamic value in children!) {
      if (value?.styles != null &&
          value.styles is DSViewStyles &&
          (value.styles as DSViewStyles).position ==
              DSViewStylesPosition.absolute) {
        absolutes.add(value as Widget);
      } else {
        relatives.add(value as Widget);
      }
    }
    return [...sortWidgets(relatives), ...sortWidgets(absolutes)];
  }

  /// 隐藏
  bool get shouldRender {
    if (styles.isNone) {
      return false;
    }
    return true;
  }

  /// 是否含有子元素
  bool get hasChild {
    return child != null;
  }

  /// 是否含有子元素集
  bool get hasChildren {
    return children != null && children!.isNotEmpty;
  }

  /// 父元素
  Widget styledView({required Widget child}) {
    // 父元素
    Widget styledWidget = Styled.widget(child: child);

    // 内边距
    if (styles.isPaddingAvailable) {
      styledWidget = styledWidget.padding(
        all: styles.padding,
        horizontal: styles.paddingHorizontal,
        vertical: styles.paddingVertical,
        top: styles.paddingTop,
        bottom: styles.paddingBottom,
        left: styles.paddingLeft,
        right: styles.paddingRight,
      );
    }

    // 宽高
    if (styles.isLayoutAvailable) {
      styledWidget = styledWidget.constrained(
        width: styles.width,
        height: styles.height,
        minWidth: styles.minWidth ?? 0,
        maxWidth: styles.maxWidth ?? double.infinity,
        minHeight: styles.minHeight ?? 0,
        maxHeight: styles.maxHeight ?? double.infinity,
      );
    }

    styledWidget = styledWidget.decorated(
      color: styles.backgroundColor,
      image: styles.backgroundImage,
      border: styles.nativeBorder,
      borderRadius: styles.nativeBorderRadius,
      boxShadow: styles.nativeBoxShadowList,
      gradient: styles.backgroundGradient,
      // BlendMode backgroundBlendMode,
      shape: BoxShape.rectangle,
      position: DecorationPosition.background,
    );

    if (styles.overflow == DSViewStylesOverflow.hidden) {
      styledWidget = styledWidget.clipRRect(
        all: styles.borderRadius ?? 0.0,
        topLeft: styles.borderTopLeftRadius ?? styles.borderRadius ?? 0.0,
        topRight: styles.borderTopRightRadius ?? styles.borderRadius ?? 0.0,
        bottomLeft: styles.borderBottomLeftRadius ?? styles.borderRadius ?? 0.0,
        bottomRight:
            styles.borderBottomRightRadius ?? styles.borderRadius ?? 0.0,
      );
    }

    if (styles.isOpacityAvailable) {
      styledWidget = styledWidget.opacity(
        styles.opacity!,
      );
    }

    if (styles.isElevationAvailable) {
      styledWidget = styledWidget.elevation(styles.elevation!);
    }

    // 外边距
    if (styles.isMarginAvailable) {
      styledWidget = styledWidget.padding(
        all: styles.margin,
        horizontal: styles.marginHorizontal,
        vertical: styles.marginVertical,
        top: styles.marginTop,
        bottom: styles.marginBottom,
        left: styles.marginLeft,
        right: styles.marginRight,
      );
    }

    // 定位
    if (styles.position == DSViewStylesPosition.absolute) {
      styledWidget = styledWidget.positioned(
        left: styles.left,
        top: styles.top,
        right: styles.right,
        bottom: styles.bottom,
      );
    }

    // flex
    if (styles.position == DSViewStylesPosition.relative &&
        styles.flex != null &&
        styles.flex! > 0) {
      styledWidget = styledWidget.expanded(flex: styles.flex!);
    }

    // 返回
    return styledWidget;
  }

  /// 渲染
  Widget renderView() {
    // 无内容
    Widget renderWidget = Container(width: 0, height: 0);

    // 有内容
    if (hasChild || hasChildren) {
      if (hasChild && styles.isBlock) {
        renderWidget = Container(child: child);
      }
      // 流式布局
      else if (styles.isFlex && hasChildren) {
        // 换行
        if (styles.isWrap) {
          renderWidget = Wrap(
            direction: styles.direction,
            alignment: styles.nativeWrapAlignment,
            runAlignment: styles.nativeWrapAlignment,
            crossAxisAlignment: styles.nativeWrapCrossAlignment,
            children:
                styles.isReverse ? children!.reversed.toList() : children!,
          );
        }
        // 非换行
        else {
          // 横向
          if (styles.isRow) {
            renderWidget =
                (styles.isRowReverse ? children!.reversed.toList() : children)!
                    .toRow(
              mainAxisAlignment: styles.nativeMainAxisAlignment,
              mainAxisSize: styles.nativeMainAxisSize,
              crossAxisAlignment: styles.nativeCrossAxisAlignment,
              textDirection: styles.nativeTextDirection,
              verticalDirection: styles.nativeVerticalDirection,
            );
          } else {
            // 纵向
            renderWidget = (styles.isColumnReverse
                    ? children!.reversed.toList()
                    : children)!
                .toColumn(
              mainAxisAlignment: styles.nativeMainAxisAlignment,
              mainAxisSize: styles.nativeMainAxisSize,
              crossAxisAlignment: styles.nativeCrossAxisAlignment,
              textDirection: styles.nativeTextDirection,
              verticalDirection: styles.nativeVerticalDirection,
            );
          }
        }
      }
      // 叠加布局
      else if (styles.isStack && hasChildren) {
        renderWidget = sortedChildren.toStack(
          alignment: styles.nativeStackAlignment,
          textDirection: styles.nativeTextDirection,
          clipBehavior: Clip.none,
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

    properties.add(DiagnosticsProperty<DSViewStyles>('styles', styles));
    properties.add(DiagnosticsProperty<List<Widget>>('children', children));
  }
}
