import 'package:flutter/material.dart';

import 'index_bar_theme.dart';

/// 简单的模型
class DSIndexBarSimpleModel {
  String title;

  List<String>? child;

  ///
  DSIndexBarSimpleModel({
    required this.title,
    this.child,
  });
}

class DSIndexBar extends StatefulWidget {
  /// 主体结构
  IndexedWidgetBuilder? headBuilder;

  /// 子结构
  Widget Function(BuildContext context, int section, int index)? childBuilder;

  /// 右侧索引组件
  Widget Function(BuildContext context, int index, bool isCheck)? tagBuilder;

  /// 总行数
  int? count;

  /// 子行数数组
  List<int>? childCount;

  /// 头行高
  double? headHeight;

  /// 子行高
  double? childHeight;

  /// 数据列表
  List<DSIndexBarSimpleModel>? data;

  ///
  DSIndexBar({
    required this.count,
    required this.childCount,
    required this.headBuilder,
    required this.childBuilder,
    required this.tagBuilder,
    required this.headHeight,
    required this.childHeight,
  });

  /// 简易版
  DSIndexBar.simple({
    required this.data,
  });

  @override
  _DSIndexBarState createState() => _DSIndexBarState();
}

class _DSIndexBarState extends State<DSIndexBar> {
  final ScrollController _controller = ScrollController();

  int showIndex = 0;

  double headTop = 0;

  double tagHeight = 0;

  GlobalKey tagKey = GlobalKey();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _controller.addListener(() {
      double pos = _controller.offset;

      for (int i = 0; i < widget.count!; i++) {
        double min = getPositionByIndex(i);
        double max = getPositionByIndex(i + 1);

        if (pos > min && pos <= max) {
          showIndex = i;
        }
      }

      pos = _controller.offset;
      final double min = getPositionByIndex(showIndex + 1) - widget.headHeight!;
      final double max = getPositionByIndex(showIndex + 1);
      if (pos < 0) {
        headTop = -pos;
      } else if (pos > min && pos < max) {
        headTop = min - pos;
        if (headTop < -widget.headHeight!) {
          headTop = 0;
        }
      } else {
        headTop = 0;
      }

      setState(() {});
    });

    Future.delayed(Duration(microseconds: 50), () {
      tagHeight =
          (tagKey.currentContext!.findRenderObject() as RenderBox).size.height;
    });
  }

  void initData(DSIndexBarThemeData indexBarThemeData) {
    widget.headHeight ??= indexBarThemeData.headHeight;
    widget.childHeight ??= indexBarThemeData.childHeight;

    widget.count = widget.data!.length;
    widget.childCount = widget.data!.map((item) {
      return item.child?.length ?? 0;
    }).toList();

    widget.headBuilder = (BuildContext context, int index) {
      return Container(
        height: widget.headHeight,
        decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(color: indexBarThemeData.dividerColor!)),
          color: indexBarThemeData.headColor,
        ),
        padding: EdgeInsets.symmetric(horizontal: indexBarThemeData.padding!),
        child: Row(
          children: [
            Text(
              widget.data![index].title,
              style: TextStyle(
                  color: indexBarThemeData.headColor,
                  fontSize: indexBarThemeData.headSize),
            )
          ],
        ),
      );
    };

    widget.childBuilder = (BuildContext context, int section, int index) {
      if (widget.data![section].child != null) {
        return Container(
          height: widget.childHeight,
          decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: indexBarThemeData.dividerColor!)),
              color: indexBarThemeData.childColor),
          padding: EdgeInsets.symmetric(horizontal: indexBarThemeData.padding!),
          child: Row(
            children: [
              Text(
                widget.data![section].child![index],
                style: TextStyle(
                    color: indexBarThemeData.childTextColor,
                    fontSize: indexBarThemeData.childSize),
              )
            ],
          ),
        );
      } else {
        return Container();
      }
    };

    widget.tagBuilder = (BuildContext context, int index, bool isCheck) {
      return Container(
        padding: const EdgeInsets.all(5),
        margin: const EdgeInsets.only(bottom: 2),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            widget.data![index].title,
            style: TextStyle(
                color: isCheck
                    ? indexBarThemeData.tagCheckColor
                    : indexBarThemeData.tagColor),
          ),
        ),
      );
    };

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    DSIndexBarThemeData indexBarTheme = DSIndexBarTheme.of(context);

    if (widget.headBuilder == null) {
      initData(indexBarTheme);
    }

    return widget.headBuilder == null
        ? Container()
        : ClipRect(
            child: Container(
              child: Stack(
                children: [
                  ScrollConfiguration(
                    behavior: _OverScrollBehavior(),
                    child: ListView.builder(
                      controller: _controller,
                      itemCount: widget.count,
                      itemBuilder: (BuildContext context, int index) {
                        return Column(
                          children: [
                            widget.headBuilder!(context, index),
                            Column(
                              children: List.filled(
                                      widget.childCount![index], null,
                                      growable: false)
                                  .asMap()
                                  .keys
                                  .map((i) {
                                return widget.childBuilder!(context, index, i);
                              }).toList(),
                            )
                          ],
                        );
                      },
                    ),
                  ),
                  Positioned(
                      top: headTop,
                      left: 0,
                      right: 0,
                      child: widget.headBuilder!(context, showIndex)),
                  Positioned(
                    right: 10,
                    top: 0,
                    bottom: 0,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onVerticalDragUpdate: (DragUpdateDetails details) {
                            num temp = widget.count! *
                                (details.localPosition.dy / tagHeight);
                            final double pixels =
                                getPositionByIndex(temp.toInt()) + 1;
                            _controller.jumpTo(
                              pixels,
                            );
                          },
                          child: Column(
                            key: tagKey,
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.filled(widget.count!, null,
                                    growable: false)
                                .asMap()
                                .keys
                                .map((i) {
                              return InkWell(
                                onTap: () {
                                  print("onTap");
                                  final double pixels =
                                      getPositionByIndex(i) + 1;
                                  _controller.jumpTo(
                                    pixels,
                                  );
                                  // _controller.animateTo(pixels,
                                  //     duration: const Duration(milliseconds: 500),
                                  //     curve: Curves.linear);
                                },
                                child: widget.tagBuilder!(
                                    context, i, i == showIndex),
                              );
                            }).toList(),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
  }

  double getPositionByIndex(int index) {
    double pixels = 0;
    for (int m = 0; m < widget.count!; m++) {
      if (m >= index) {
        break;
      }
      pixels += widget.headHeight!;
      pixels += widget.childCount![m] * widget.childHeight!;
    }
    return pixels;
  }
}

class _OverScrollBehavior extends ScrollBehavior {
  @override
  Widget buildViewportChrome(
      BuildContext context, Widget child, AxisDirection axisDirection) {
    if (getPlatform(context) == TargetPlatform.android ||
        getPlatform(context) == TargetPlatform.fuchsia) {
      return GlowingOverscrollIndicator(
        child: child,
        showLeading: false,
        showTrailing: false,
        axisDirection: axisDirection,
        color: Theme.of(context).accentColor,
      );
    } else {
      return child;
    }
  }
}
