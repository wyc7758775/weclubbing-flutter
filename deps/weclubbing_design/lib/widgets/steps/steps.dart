import 'package:flutter/material.dart';

///方向
enum DSStepsDirection {
  ///横向
  horizontal,

  ///纵向
  vertical
}

/// 点对齐
enum DSStepsAlign {
  /// 前
  start,

  /// 居中
  center,

  /// 后
  end
}

/// 点位置
enum DSStepsPosition {
  /// 前
  start,

  /// 后
  end
}

/// 步骤条
class DSSteps extends StatefulWidget {
  ///构造item
  Widget Function(BuildContext context, int index)? itemBuilder;

  /// 步骤长度
  int? itemCount;

  /// 当前步骤索引
  int? active;

  /// 是否滚动
  bool isScrollable;

  /// 步宽
  double stepWidth;

  /// 方向
  DSStepsDirection direction;

  /// 点对齐
  DSStepsAlign align;

  /// 点位置
  DSStepsPosition position;

  /// 竖直方向是否倒序
  bool? reverse;

  /// 样式
  // DSStepsStyles? styles;

  /// 自定义已完成组件
  Widget? finishView;

  /// 自定义未完成组件
  Widget? unFinishView;

  /// 自定义激活组件
  Widget? activeView;

  // DSStepsStyles get _styles => styles ?? DSStepsStyles();

  ///构造
  DSSteps(
      {Key? key,
      this.itemCount = 0,
      this.active = 0,
      required this.itemBuilder,
      this.isScrollable = false,
      this.stepWidth = 150,
      this.align = DSStepsAlign.center,
      this.position = DSStepsPosition.start,
      this.reverse = true,
      // this.styles,
      this.finishView,
      this.unFinishView,
      this.activeView,
      this.direction = DSStepsDirection.horizontal})
      : super(key: key);

  @override
  _DSStepsState createState() => _DSStepsState();
}

class _DSStepsState extends State<DSSteps> {
  final ScrollController _scrollController = ScrollController();

  int touchIndex = 0;

  double? iconSize;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.direction == DSStepsDirection.horizontal) {
      return getHorizontalSteps();
    } else {
      return getVerticalSteps();
    }
  }

  /// 水平方向
  Widget getHorizontalSteps() {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double cellWidth = widget.isScrollable
            ? widget.stepWidth
            : (constraints.maxWidth / widget.itemCount!);
        return Row(
          children: [
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                controller: _scrollController,
                itemCount: widget.itemCount,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return IntrinsicWidth(
                    child: Column(
                      verticalDirection:
                          widget.position == DSStepsPosition.start
                              ? VerticalDirection.down
                              : VerticalDirection.up,
                      children: [
                        Container(
                          width: cellWidth,
                          height: iconSize,
                          margin: EdgeInsets.only(
                            top:
                                widget.position == DSStepsPosition.end ? 10 : 0,
                            bottom: widget.position == DSStepsPosition.start
                                ? 10
                                : 0,
                          ),
                          child: Row(
                            children: [
                              getLeftLine(index),
                              getPoint(index),
                              getRightLine(index)
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [widget.itemBuilder!(context, index)],
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  /// 垂直方向
  Widget getVerticalSteps() {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      removeBottom: true,
      child: ListView.builder(
        reverse: widget.reverse!,
        controller: _scrollController,
        itemCount: widget.itemCount,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return IntrinsicHeight(
            child: Row(
              textDirection: widget.position == DSStepsPosition.start
                  ? TextDirection.ltr
                  : TextDirection.rtl,
              children: [
                Container(
                  width: iconSize,
                  margin: EdgeInsets.only(
                    left: widget.position == DSStepsPosition.end ? 10 : 0,
                    right: widget.position == DSStepsPosition.start ? 10 : 0,
                  ),
                  child: Column(
                    children: [
                      getLeftLine(index),
                      getPoint(index),
                      getRightLine(index),
                    ],
                  ),
                ),
                Expanded(child: widget.itemBuilder!(context, index))
              ],
            ),
          );
        },
      ),
    );
  }

  Widget getLeftLine(int index) {
    Color? backgroundColor;

    if (widget.direction == DSStepsDirection.horizontal) {
      if (index != 0) {
        backgroundColor =
            (widget.active! >= index) ? Colors.blue : Colors.grey[400];
      }
    } else {
      if (widget.reverse!) {
        backgroundColor = widget.itemCount! - 1 == index
            ? Colors.transparent
            : (widget.active! <= index)
                ? Colors.grey[400]
                : Colors.blue;
      } else {
        backgroundColor = index == 0
            ? Colors.transparent
            : (widget.active! >= index)
                ? Colors.blue
                : Colors.grey[400];
      }
    }
    final double? width =
        widget.direction == DSStepsDirection.vertical ? 1 : null;
    final double? height =
        widget.direction == DSStepsDirection.horizontal ? 1 : null;

    return Expanded(
      child: Container(
        width: width,
        height: height,
        color: backgroundColor,
        margin: EdgeInsets.only(
          right: widget.direction == DSStepsDirection.horizontal ? 10 : 0,
          bottom: widget.direction == DSStepsDirection.vertical ? 10 : 0,
        ),
      ),
    );
  }

  Widget getRightLine(int index) {
    Color? backgroundColor;

    if (widget.direction == DSStepsDirection.horizontal) {
      if (index != widget.itemCount! - 1) {
        backgroundColor =
            (widget.active! <= index) ? Colors.grey[400] : Colors.blue;
      }
    } else {
      if (widget.reverse!) {
        backgroundColor = index == 0
            ? Colors.transparent
            : (widget.active! >= index)
                ? Colors.blue
                : Colors.grey[400];
      } else {
        backgroundColor = widget.itemCount! - 1 == index
            ? Colors.transparent
            : (widget.active! <= index)
                ? Colors.grey[400]
                : Colors.blue;
      }
    }

    return Expanded(
      child: Container(
        width: widget.direction == DSStepsDirection.vertical ? 1 : null,
        height: widget.direction == DSStepsDirection.horizontal ? 1 : null,
        color: backgroundColor,
        margin: EdgeInsets.only(
          left: widget.direction == DSStepsDirection.horizontal ? 10 : 0,
          top: widget.direction == DSStepsDirection.vertical ? 10 : 0,
        ),
      ),
    );
  }

  Widget getPoint(int index) {
    if (widget.active! > index) {
      return getFinishPoint();
    } else if (widget.active == index) {
      return getActivePoint();
    } else {
      return getUnfinished();
    }
  }

  Widget getFinishPoint() {
    return widget.finishView ??
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.blue,
          ),
        );
  }

  Widget getActivePoint() {
    final GlobalKey _point = GlobalKey();

    if (iconSize == null) {
      Future.delayed(const Duration(microseconds: 50), () {
        final RenderBox renderBox =
            _point.currentContext!.findRenderObject() as RenderBox;

        iconSize = renderBox.size.width;

        setState(() {});
      });
    }

    return widget.activeView == null
        ? Container(
            key: _point,
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                width: 4,
                color: Colors.blue[100]!,
              ),
              color: Colors.blue,
            ),
          )
        : Row(
            key: _point,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [widget.activeView!],
          );
  }

  Widget getUnfinished() {
    return widget.unFinishView ??
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(
              Radius.circular(4),
            ),
            color: Colors.grey[500],
          ),
        );
  }
}
