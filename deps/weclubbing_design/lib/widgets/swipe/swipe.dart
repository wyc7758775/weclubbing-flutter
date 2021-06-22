import 'dart:async';

import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';

/// 轮播
class DSSwipe extends StatefulWidget {
  /// imageList
  List<String>? imageList;

  /// 子组件
  List<Widget>? children;

  /// 指示器位置
  AlignmentGeometry indicatorPosition;

  /// 样式
  DSSwipeStyles? styles;

  /// 自动播放
  bool autoPlay;

  /// 间隔时长
  int duration;

  /// 一开始显示第几页
  int page;

  /// 是否可以手动滑动
  bool touchable;

  /// 是否显示指示器
  bool showIndicators;

  /// 方向
  Axis scrollDirection;

  /// 页面改变回调
  Function(int)? onChange;

  /// 页面点击回调
  Function(int)? click;

  /// 自定义指示器
  Widget? indicator;

  ///
  DSSwipeStyles get _styles => styles ?? DSSwipeStyles();

  ///
  List get list => imageList ?? children!;

  /// 构造
  DSSwipe({
    Key? key,
    this.autoPlay = true,
    this.duration = 3000,
    this.touchable = true,
    this.showIndicators = true,
    this.scrollDirection = Axis.horizontal,
    this.page = 0,
    this.imageList,
    this.children,
    this.indicatorPosition = Alignment.bottomCenter,
    this.onChange,
    this.click,
    this.indicator,
    this.styles,
  })  : assert(imageList != null || children != null),
        super(key: key);

  @override
  _DSSwipeState createState() => _DSSwipeState();
}

class _DSSwipeState extends State<DSSwipe> {
  List<Widget> pageList = [];

  PageController? _pageController;

  int _index = 0;

  int total = 0;

  Timer? _timer;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _pageController = PageController(initialPage: 1);

    _pageController!.addListener(() {
      double page = _pageController!.page!;

      _index = _pageController!.page!.toInt();

      if (widget.autoPlay) {
        if (page == _index) {
          if (!_timer!.isActive) {
            initTimer();
          }
        }
      }

      if (page == 0) {
        _pageController!.jumpToPage(total - 2);
      } else if (page == total - 1) {
        _pageController!.jumpToPage(1);
      }
    });

    initTimer();
  }

  void initTimer() {
    if (widget.autoPlay) {
      _timer = Timer.periodic(
          Duration(milliseconds: widget.duration), (time) => change());
    }
  }

  void change() {
    if (_index < total) {
      _index++;
    } else {
      _index = 0;
    }

    _pageController!.animateToPage(
      _index,
      curve: Curves.ease,
      duration: const Duration(milliseconds: 1000),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    if (_pageController != null) {
      _pageController!.dispose();
    }
    if (_timer != null) {
      _timer!.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanDown: (details) {
        _timer?.cancel();
      },
      child: Stack(
        alignment: widget.indicatorPosition,
        children: [
          Container(
            width: widget._styles.containerStyles!.width,
            height: widget._styles.containerStyles!.height,
            color: widget._styles.containerStyles!.color,
            child: PageView.builder(
              itemCount: total = (widget.list).length + 2,
              physics: const BouncingScrollPhysics(),
              controller: _pageController,
              scrollDirection: widget.scrollDirection,
              onPageChanged: (int index) {
                _index = index;

                if (widget.onChange != null &&
                    index > 0 &&
                    index <= widget.list.length) {
                  widget.onChange!(index);
                }
                setState(() {});
              },
              itemBuilder: (BuildContext context, int index) {
                return initPage(context, index);
              },
            ),
          ),
          if (widget.showIndicators)
            Positioned(
              bottom: (widget.indicatorPosition == Alignment.bottomLeft ||
                      widget.indicatorPosition == Alignment.bottomCenter ||
                      widget.indicatorPosition == Alignment.bottomRight)
                  ? 20
                  : null,
              top: (widget.indicatorPosition == Alignment.topLeft ||
                      widget.indicatorPosition == Alignment.topCenter ||
                      widget.indicatorPosition == Alignment.topRight)
                  ? 20
                  : null,
              left: (widget.indicatorPosition == Alignment.centerLeft ||
                      widget.indicatorPosition == Alignment.bottomLeft ||
                      widget.indicatorPosition == Alignment.topLeft)
                  ? 20
                  : null,
              right: (widget.indicatorPosition == Alignment.centerRight ||
                      widget.indicatorPosition == Alignment.bottomRight ||
                      widget.indicatorPosition == Alignment.topRight)
                  ? 20
                  : null,
              child: widget.indicator ?? getIndicator(),
            )
        ],
      ),
    );
  }

  Widget getIndicator() {
    return Wrap(
      direction: widget.scrollDirection,
      spacing: 10,
      children: widget.list.asMap().keys.map((i) {
        return Container(
          width: widget._styles.indicatorStyles!.width,
          height: widget._styles.indicatorStyles!.height,
          decoration: BoxDecoration(
            color: (_index - 1 == i || (i == 0 && _index == 0)) ||
                    ((i == widget.list.length - 1) &&
                        (_index == widget.list.length + 1))
                ? Colors.white
                : Colors.white.withOpacity(0.5),
            borderRadius: widget._styles.indicatorStyles!.borderRadius,
          ),
        );
      }).toList(),
    );
  }

  Widget initPage(BuildContext context, int index) {
    Widget view;
    if (widget.list is List<String>) {
      String? temp;
      if (index == 0) {
        temp = widget.imageList![widget.imageList!.length - 1];
      } else if (index == total - 1) {
        temp = widget.imageList![0];
      } else {
        temp = widget.imageList![index - 1];
      }
      view = Image.network(temp);
    } else {
      if (index == 0) {
        view = widget.list[widget.list.length - 1] as Widget;
      } else if (index == total - 1) {
        view = view = widget.list[0] as Widget;
      } else {
        view = widget.list[index - 1] as Widget;
      }
    }
    return GestureDetector(
      onTap: () {
        if (widget.autoPlay) {
          initTimer();
        }
        if (widget.click != null) {
          widget.click!(index);
        }
      },
      child: view,
    );
  }
}
