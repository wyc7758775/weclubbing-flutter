import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../badge/badge.dart';
import '../button/button.dart';
import '../icon/icon.dart';
import '../text/text.dart';

part 'grid_item.dart';

part 'grid_theme.dart';

/// 宫格
class DSGrid extends StatefulWidget {
  /// 构造
  const DSGrid({
    Key? key,
    this.columnNum = 4,
    this.iconSize,
    this.gutter = 0.0,
    this.border = false,
    this.center = true,
    this.square = false,
    this.clickable = false,
    this.scrollable = false,
    this.showScrollBar = true,
    this.scrollableLineNum = 8,
    this.contentDirection = Axis.vertical,
    this.children = const <DSGridItem>[],
  })  : assert(columnNum > 0),
        assert(gutter >= 0),
        super(key: key);

  /// 列数
  final int columnNum;

  /// 图标大小
  final double? iconSize;

  /// 格子之间的间距
  final double gutter;

  /// 是否显示边框
  final bool border;

  /// 是否将格子内容居中显示
  final bool center;

  /// 是否将格子固定为正方形
  final bool square;

  /// 是否开启格子点击反馈
  final bool clickable;

  /// 滚动
  final bool scrollable;

  /// 是否显示滚动条
  final bool showScrollBar;

  /// 滚动时一行个数
  final int scrollableLineNum;

  /// 格子内容排列的方向，可选值为 `horizontal` `vertical`
  final Axis contentDirection;

  /// 内容
  final List<Widget> children;

  @override
  _DSGridState createState() => _DSGridState();
}

class _DSGridState extends State<DSGrid> {
  /// 滚动条偏移
  final _alignmentY = ValueNotifier<double>(-1.0);

  @override
  Widget build(BuildContext context) {
    if (widget.children.isEmpty) {
      return const SizedBox.shrink();
    }
    final _children = [...widget.children];
    final leftNum =
        widget.scrollable ? widget.scrollableLineNum : widget.columnNum;
    final left = _children.length % leftNum;
    final leftLength = left > 0 ? leftNum - left : 0;
    if (leftLength > 0) {
      for (var i = 0; i < leftLength; i++) {
        _children.add(const DSGridItem());
      }
    }
    final gridThemeData = DSGridTheme.of(context);
    final borderColor = gridThemeData.borderColor ?? Colors.transparent;
    final borderWidth = gridThemeData.borderWidth ?? 0;
    final borderSide = BorderSide(color: borderColor, width: borderWidth);
    final decoration = widget.border && widget.gutter == 0.0
        ? BoxDecoration(border: Border(top: borderSide))
        : null;
    return Container(
      decoration: decoration,
      padding: EdgeInsets.only(left: widget.gutter),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) =>
            DSGridScope(
          parent: widget,
          constraints: constraints,
          child: widget.scrollable
              ? buildScrollable(context, constraints)
              : buildContent(context),
        ),
      ),
    );
  }

  Widget buildScrollable(BuildContext context, BoxConstraints constraints) {
    final gridThemeData = DSGridTheme.of(context);
    final scrollableContent = buildScrollableContent(context, constraints);
    if (!widget.showScrollBar) {
      return scrollableContent;
    }
    return NotificationListener<ScrollNotification>(
      onNotification: _handleScrollNotification,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          scrollableContent,
          ValueListenableBuilder<double>(
            valueListenable: _alignmentY,
            builder: (context, value, child) {
              return Container(
                alignment: Alignment(value, 0.5),
                width: gridThemeData.scrollBarWidth,
                height: gridThemeData.scrollBarHeight,
                padding: gridThemeData.scrollBarPadding,
                margin: gridThemeData.scrollBarMargin,
                decoration: BoxDecoration(
                  color: gridThemeData.scrollBarColor,
                  borderRadius:
                      BorderRadius.circular(gridThemeData.scrollBarRadius ?? 0),
                ),
                child: child,
              );
            },
            child: Container(
              width: gridThemeData.scrollBarIndicatorWidth,
              height: gridThemeData.scrollBarIndicatorHeight,
              decoration: BoxDecoration(
                color: gridThemeData.scrollBarIndicatorColor,
                borderRadius:
                    BorderRadius.circular(gridThemeData.scrollBarRadius ?? 0),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildScrollableContent(
      BuildContext context, BoxConstraints constraints) {
    final scrollableWidth =
        widget.scrollableLineNum * constraints.maxWidth / widget.columnNum;
    return ScrollConfiguration(
      behavior: _DSGridScrollBehavior(),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: scrollableWidth,
          ),
          child: buildContent(context),
        ),
      ),
    );
  }

  Widget buildContent(BuildContext context) {
    final _length = widget.children.length;
    final _children = [...widget.children];
    final leftNum =
        widget.scrollable ? widget.scrollableLineNum : widget.columnNum;
    final left = _length % leftNum;
    final leftLength = left > 0 ? leftNum - left : 0;
    if (leftLength > 0) {
      for (var i = 0; i < leftLength; i++) {
        _children.add(const DSGridItem());
      }
    }
    return Container(
      margin: EdgeInsets.only(bottom: widget.gutter),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: _children,
      ),
    );
  }

  /// 滚动监听
  bool _handleScrollNotification(ScrollNotification notification) {
    final ScrollMetrics metrics = notification.metrics;
    _alignmentY.value = -1 + (metrics.pixels / metrics.maxScrollExtent) * 2;
    return true;
  }
}

/// 作用域
class DSGridScope extends InheritedWidget {
  /// 构造
  const DSGridScope({
    Key? key,
    required this.parent,
    required this.constraints,
    required Widget child,
  }) : super(key: key, child: child);

  /// 父节点
  final DSGrid parent;

  /// 布局约束
  final BoxConstraints constraints;

  /// 上下文
  static DSGridScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<DSGridScope>();
    if (scope == null) {
      throw 'GridItem must be a child widget of Grid';
    }
    return scope;
  }

  @override
  bool updateShouldNotify(DSGridScope oldWidget) {
    return parent != oldWidget.parent || constraints != oldWidget.constraints;
  }
}

class _DSGridScrollBehavior extends ScrollBehavior {
  @override
  Widget buildViewportChrome(
      BuildContext context, Widget child, AxisDirection axisDirection) {
    return GlowingOverscrollIndicator(
      showLeading: false,
      showTrailing: false,
      axisDirection: axisDirection,
      color: Colors.transparent,
      child: child,
    );
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics();
  }
}
